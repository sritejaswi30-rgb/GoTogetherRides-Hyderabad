import 'dart:math';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class MvpEndpoint extends Endpoint {
  Future<UserProfile> upsertProfile(
    Session session,
    UserProfile profile,
  ) async {
    if (profile.id == null) {
      return await UserProfile.db.insertRow(session, profile);
    }
    return await UserProfile.db.updateRow(session, profile);
  }

  Future<UserProfile> setCorporateBadge(
    Session session,
    int profileId,
    String corporateEmail,
  ) async {
    final profile = await UserProfile.db.findById(session, profileId);
    if (profile == null) throw Exception('Profile not found');

    final domain = corporateEmail.split('@').last.toLowerCase();
    const blocked = {'gmail.com', 'yahoo.com', 'outlook.com', 'hotmail.com'};
    if (!corporateEmail.contains('@') || blocked.contains(domain)) {
      throw Exception('Please enter a valid company work email');
    }

    profile.corporateEmail = corporateEmail;
    profile.isCorporateVerified = true;
    return await UserProfile.db.updateRow(session, profile);
  }

  Future<RideBooking> requestBooking(
    Session session, {
    required int rideOfferId,
    required int passengerId,
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    required int seatsBooked,
  }) async {
    final offer = await RideOffer.db.findById(session, rideOfferId);
    final passenger = await UserProfile.db.findById(session, passengerId);
    if (offer == null || passenger == null) {
      throw Exception('Ride offer or passenger not found');
    }
    if (offer.availableSeats < seatsBooked) {
      throw Exception('Not enough seats available');
    }

    // Indian MVP Business Model: 0% driver commission, ₹10 passenger fee (₹0 with Commuter Pass)
    final baseFare = offer.pricePerSeat * seatsBooked;
    final convenienceFee = passenger.hasCommuterPass ? 0.0 : 10.0;
    final code = (1000 + Random().nextInt(9000)).toString();

    final booking = RideBooking(
      rideOfferId: rideOfferId,
      passengerId: passengerId,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      dropLat: dropLat,
      dropLng: dropLng,
      seatsBooked: seatsBooked,
      baseFare: baseFare,
      convenienceFee: convenienceFee,
      paymentStatus: 'pending',
      bookingStatus: 'requested',
      startOtp: code,
    );

    return await RideBooking.db.insertRow(session, booking);
  }

  Future<RideBooking> respondBooking(
    Session session,
    int bookingId,
    bool accept,
  ) async {
    final booking = await RideBooking.db.findById(session, bookingId);
    if (booking == null) throw Exception('Booking not found');

    if (accept) {
      final offer = await RideOffer.db.findById(session, booking.rideOfferId);
      if (offer != null && offer.availableSeats >= booking.seatsBooked) {
        offer.availableSeats -= booking.seatsBooked;
        await RideOffer.db.updateRow(session, offer);
      }
      booking.bookingStatus = 'accepted';
    } else {
      booking.bookingStatus = 'cancelled';
    }

    return await RideBooking.db.updateRow(session, booking);
  }

  Future<RideBooking> startRideWithOtp(
    Session session,
    int bookingId,
    String otp,
  ) async {
    final booking = await RideBooking.db.findById(session, bookingId);
    if (booking == null) throw Exception('Booking not found');
    if (booking.startOtp != otp.trim()) {
      throw Exception('Invalid pickup code');
    }

    booking.bookingStatus = 'started';
    return await RideBooking.db.updateRow(session, booking);
  }

  Future<Map<String, dynamic>> createRazorpaySplitPayload(
    Session session,
    int bookingId,
  ) async {
    final booking = await RideBooking.db.findById(session, bookingId);
    if (booking == null) throw Exception('Booking not found');

    final driverTransferPaise = (booking.baseFare * 100).round();
    final platformFeePaise = (booking.convenienceFee * 100).round();

    return {
      'bookingId': bookingId,
      'currency': 'INR',
      'totalPaise': driverTransferPaise + platformFeePaise,
      'driverTransferPaise': driverTransferPaise, // 100% to vehicle owner
      'platformFeePaise': platformFeePaise, // ₹10 or ₹0 with Commuter Pass
    };
  }

  Future<UserProfile> buyMonthlyCommuterPass(
    Session session,
    int profileId,
  ) async {
    final profile = await UserProfile.db.findById(session, profileId);
    if (profile == null) throw Exception('Profile not found');

    profile.hasCommuterPass = true;
    profile.passExpiry = DateTime.now().toUtc().add(const Duration(days: 30));
    return await UserProfile.db.updateRow(session, profile);
  }

  Stream<LocationUpdate> trackRide(Session session, int rideId) async* {
    await for (final msg
        in session.messages.createStream<LocationUpdate>('ride_$rideId')) {
      yield msg;
    }
  }

  Future<void> pushLocation(Session session, LocationUpdate update) async {
    await session.messages.postMessage('ride_${update.rideId}', update);
  }
}