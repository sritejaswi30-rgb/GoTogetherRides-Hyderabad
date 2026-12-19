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
import 'dart:async' as _ida;

import 'package:gotogether_rides_client/src/protocol/location_update.dart'
    as _if9ny0su;
import 'package:gotogether_rides_client/src/protocol/ride_booking.dart'
    as _ighkagho;
import 'package:gotogether_rides_client/src/protocol/ride_offer.dart'
    as _iwqglswz;
import 'package:gotogether_rides_client/src/protocol/user_profile.dart'
    as _ijepyjhm;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i312scxx;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'protocol.dart' as _il2as5qe;

/// {@category Endpoint}
class EndpointMvp extends _isc.EndpointRef {
  EndpointMvp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'mvp';

  _ida.Future<_ijepyjhm.UserProfile> upsertProfile(
    _ijepyjhm.UserProfile profile,
  ) => caller.callServerEndpoint<_ijepyjhm.UserProfile>(
    'mvp',
    'upsertProfile',
    {'profile': profile},
  );

  _ida.Future<_ijepyjhm.UserProfile> setCorporateBadge(
    int profileId,
    String corporateEmail,
  ) => caller.callServerEndpoint<_ijepyjhm.UserProfile>(
    'mvp',
    'setCorporateBadge',
    {'profileId': profileId, 'corporateEmail': corporateEmail},
  );

  _ida.Future<_ighkagho.RideBooking> requestBooking({
    required int rideOfferId,
    required int passengerId,
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    required int seatsBooked,
  }) => caller.callServerEndpoint<_ighkagho.RideBooking>(
    'mvp',
    'requestBooking',
    {
      'rideOfferId': rideOfferId,
      'passengerId': passengerId,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'seatsBooked': seatsBooked,
    },
  );

  _ida.Future<_ighkagho.RideBooking> respondBooking(
    int bookingId,
    bool accept,
  ) => caller.callServerEndpoint<_ighkagho.RideBooking>(
    'mvp',
    'respondBooking',
    {'bookingId': bookingId, 'accept': accept},
  );

  _ida.Future<_ighkagho.RideBooking> startRideWithOtp(
    int bookingId,
    String otp,
  ) => caller.callServerEndpoint<_ighkagho.RideBooking>(
    'mvp',
    'startRideWithOtp',
    {'bookingId': bookingId, 'otp': otp},
  );

  _ida.Future<Map<String, dynamic>> createRazorpaySplitPayload(int bookingId) =>
      caller.callServerEndpoint<Map<String, dynamic>>(
        'mvp',
        'createRazorpaySplitPayload',
        {'bookingId': bookingId},
      );

  _ida.Future<_ijepyjhm.UserProfile> buyMonthlyCommuterPass(int profileId) =>
      caller.callServerEndpoint<_ijepyjhm.UserProfile>(
        'mvp',
        'buyMonthlyCommuterPass',
        {'profileId': profileId},
      );

  _ida.Stream<_if9ny0su.LocationUpdate> trackRide(int rideId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_if9ny0su.LocationUpdate>,
        _if9ny0su.LocationUpdate
      >('mvp', 'trackRide', {'rideId': rideId}, {});

  _ida.Future<void> pushLocation(_if9ny0su.LocationUpdate update) => caller
      .callServerEndpoint<void>('mvp', 'pushLocation', {'update': update});
}

/// {@category Endpoint}
class EndpointRide extends _isc.EndpointRef {
  EndpointRide(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ride';

  _ida.Future<_iwqglswz.RideOffer> createRideOffer(_iwqglswz.RideOffer offer) =>
      caller.callServerEndpoint<_iwqglswz.RideOffer>(
        'ride',
        'createRideOffer',
        {'offer': offer},
      );

  _ida.Future<List<_iwqglswz.RideOffer>> searchMatchingRides({
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    required DateTime preferredTime,
    required bool womenOnly,
  }) => caller.callServerEndpoint<List<_iwqglswz.RideOffer>>(
    'ride',
    'searchMatchingRides',
    {
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'preferredTime': preferredTime,
      'womenOnly': womenOnly,
    },
  );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _i312scxx.Caller auth = _i312scxx.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(_isc.MethodCallContext, Object, StackTrace)? onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointMvp mvp = EndpointMvp(this);

  late final EndpointRide ride = EndpointRide(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'mvp': mvp,
    'ride': ride,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'auth': modules.auth,
  };
}
