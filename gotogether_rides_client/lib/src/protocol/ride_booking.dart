/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class RideBooking
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideBooking._({
    this.id,
    required this.rideOfferId,
    required this.passengerId,
    required this.pickupLat,
    required this.pickupLng,
    required this.dropLat,
    required this.dropLng,
    int? seatsBooked,
    required this.baseFare,
    required this.convenienceFee,
    String? paymentStatus,
    String? bookingStatus,
    required this.startOtp,
  }) : seatsBooked = seatsBooked ?? 1,
       paymentStatus = paymentStatus ?? 'pending',
       bookingStatus = bookingStatus ?? 'requested';

  factory RideBooking({
    int? id,
    required int rideOfferId,
    required int passengerId,
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    int? seatsBooked,
    required double baseFare,
    required double convenienceFee,
    String? paymentStatus,
    String? bookingStatus,
    required String startOtp,
  }) = _RideBookingImpl;

  factory RideBooking.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideBooking(
      id: jsonSerialization['id'] as int?,
      rideOfferId: jsonSerialization['rideOfferId'] as int,
      passengerId: jsonSerialization['passengerId'] as int,
      pickupLat: (jsonSerialization['pickupLat'] as num).toDouble(),
      pickupLng: (jsonSerialization['pickupLng'] as num).toDouble(),
      dropLat: (jsonSerialization['dropLat'] as num).toDouble(),
      dropLng: (jsonSerialization['dropLng'] as num).toDouble(),
      seatsBooked: jsonSerialization['seatsBooked'] as int?,
      baseFare: (jsonSerialization['baseFare'] as num).toDouble(),
      convenienceFee: (jsonSerialization['convenienceFee'] as num).toDouble(),
      paymentStatus: jsonSerialization['paymentStatus'] as String?,
      bookingStatus: jsonSerialization['bookingStatus'] as String?,
      startOtp: jsonSerialization['startOtp'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideOfferId;

  int passengerId;

  double pickupLat;

  double pickupLng;

  double dropLat;

  double dropLng;

  int seatsBooked;

  double baseFare;

  double convenienceFee;

  String paymentStatus;

  String bookingStatus;

  String startOtp;

  /// Returns a shallow copy of this [RideBooking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideBooking copyWith({
    int? id,
    int? rideOfferId,
    int? passengerId,
    double? pickupLat,
    double? pickupLng,
    double? dropLat,
    double? dropLng,
    int? seatsBooked,
    double? baseFare,
    double? convenienceFee,
    String? paymentStatus,
    String? bookingStatus,
    String? startOtp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideBooking',
      if (id != null) 'id': id,
      'rideOfferId': rideOfferId,
      'passengerId': passengerId,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'seatsBooked': seatsBooked,
      'baseFare': baseFare,
      'convenienceFee': convenienceFee,
      'paymentStatus': paymentStatus,
      'bookingStatus': bookingStatus,
      'startOtp': startOtp,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideBooking',
      if (id != null) 'id': id,
      'rideOfferId': rideOfferId,
      'passengerId': passengerId,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'seatsBooked': seatsBooked,
      'baseFare': baseFare,
      'convenienceFee': convenienceFee,
      'paymentStatus': paymentStatus,
      'bookingStatus': bookingStatus,
      'startOtp': startOtp,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideBookingImpl extends RideBooking {
  _RideBookingImpl({
    int? id,
    required int rideOfferId,
    required int passengerId,
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    int? seatsBooked,
    required double baseFare,
    required double convenienceFee,
    String? paymentStatus,
    String? bookingStatus,
    required String startOtp,
  }) : super._(
         id: id,
         rideOfferId: rideOfferId,
         passengerId: passengerId,
         pickupLat: pickupLat,
         pickupLng: pickupLng,
         dropLat: dropLat,
         dropLng: dropLng,
         seatsBooked: seatsBooked,
         baseFare: baseFare,
         convenienceFee: convenienceFee,
         paymentStatus: paymentStatus,
         bookingStatus: bookingStatus,
         startOtp: startOtp,
       );

  /// Returns a shallow copy of this [RideBooking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideBooking copyWith({
    Object? id = _Undefined,
    int? rideOfferId,
    int? passengerId,
    double? pickupLat,
    double? pickupLng,
    double? dropLat,
    double? dropLng,
    int? seatsBooked,
    double? baseFare,
    double? convenienceFee,
    String? paymentStatus,
    String? bookingStatus,
    String? startOtp,
  }) {
    return RideBooking(
      id: id is int? ? id : this.id,
      rideOfferId: rideOfferId ?? this.rideOfferId,
      passengerId: passengerId ?? this.passengerId,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      dropLat: dropLat ?? this.dropLat,
      dropLng: dropLng ?? this.dropLng,
      seatsBooked: seatsBooked ?? this.seatsBooked,
      baseFare: baseFare ?? this.baseFare,
      convenienceFee: convenienceFee ?? this.convenienceFee,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      bookingStatus: bookingStatus ?? this.bookingStatus,
      startOtp: startOtp ?? this.startOtp,
    );
  }
}
