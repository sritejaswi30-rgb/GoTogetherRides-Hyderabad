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
import 'package:gotogether_rides_server/src/generated/location_update.dart'
    as _i4jg1zx8;
import 'package:gotogether_rides_server/src/generated/ride_offer.dart'
    as _ib5vsnh2;
import 'package:gotogether_rides_server/src/generated/user_profile.dart'
    as _irzfg9if;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_server/serverpod_auth_server.dart' as _i1n3uhu0;
import '../endpoints/mvp_endpoint.dart' as _i3qku2tj;
import '../endpoints/ride_endpoint.dart' as _irslfrr6;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth'] = _i1n3uhu0.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'mvp': _i3qku2tj.MvpEndpoint()
        ..initialize(
          server,
          'mvp',
          null,
        ),
      'ride': _irslfrr6.RideEndpoint()
        ..initialize(
          server,
          'ride',
          null,
        ),
    };
    connectors['mvp'] = _is.EndpointConnector(
      name: 'mvp',
      endpoint: endpoints['mvp']!,
      methodConnectors: {
        'upsertProfile': _is.MethodConnector(
          name: 'upsertProfile',
          params: {
            'profile': _is.ParameterDescription(
              name: 'profile',
              type: _is.getType<_irzfg9if.UserProfile>(),
              nullable: false,
            )
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['mvp'] as _i3qku2tj.MvpEndpoint).upsertProfile(
            session,
            params['profile'],
          ),
        ),
        'setCorporateBadge': _is.MethodConnector(
          name: 'setCorporateBadge',
          params: {
            'profileId': _is.ParameterDescription(
              name: 'profileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'corporateEmail': _is.ParameterDescription(
              name: 'corporateEmail',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['mvp'] as _i3qku2tj.MvpEndpoint).setCorporateBadge(
            session,
            params['profileId'],
            params['corporateEmail'],
          ),
        ),
        'requestBooking': _is.MethodConnector(
          name: 'requestBooking',
          params: {
            'rideOfferId': _is.ParameterDescription(
              name: 'rideOfferId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'passengerId': _is.ParameterDescription(
              name: 'passengerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pickupLat': _is.ParameterDescription(
              name: 'pickupLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupLng': _is.ParameterDescription(
              name: 'pickupLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropLat': _is.ParameterDescription(
              name: 'dropLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropLng': _is.ParameterDescription(
              name: 'dropLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'seatsBooked': _is.ParameterDescription(
              name: 'seatsBooked',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['mvp'] as _i3qku2tj.MvpEndpoint).requestBooking(
            session,
            rideOfferId: params['rideOfferId'],
            passengerId: params['passengerId'],
            pickupLat: params['pickupLat'],
            pickupLng: params['pickupLng'],
            dropLat: params['dropLat'],
            dropLng: params['dropLng'],
            seatsBooked: params['seatsBooked'],
          ),
        ),
        'respondBooking': _is.MethodConnector(
          name: 'respondBooking',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'accept': _is.ParameterDescription(
              name: 'accept',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['mvp'] as _i3qku2tj.MvpEndpoint).respondBooking(
            session,
            params['bookingId'],
            params['accept'],
          ),
        ),
        'startRideWithOtp': _is.MethodConnector(
          name: 'startRideWithOtp',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'otp': _is.ParameterDescription(
              name: 'otp',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['mvp'] as _i3qku2tj.MvpEndpoint).startRideWithOtp(
            session,
            params['bookingId'],
            params['otp'],
          ),
        ),
        'createRazorpaySplitPayload': _is.MethodConnector(
          name: 'createRazorpaySplitPayload',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['mvp'] as _i3qku2tj.MvpEndpoint)
                  .createRazorpaySplitPayload(
            session,
            params['bookingId'],
          ),
        ),
        'buyMonthlyCommuterPass': _is.MethodConnector(
          name: 'buyMonthlyCommuterPass',
          params: {
            'profileId': _is.ParameterDescription(
              name: 'profileId',
              type: _is.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['mvp'] as _i3qku2tj.MvpEndpoint)
                  .buyMonthlyCommuterPass(
            session,
            params['profileId'],
          ),
        ),
        'pushLocation': _is.MethodConnector(
          name: 'pushLocation',
          params: {
            'update': _is.ParameterDescription(
              name: 'update',
              type: _is.getType<_i4jg1zx8.LocationUpdate>(),
              nullable: false,
            )
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['mvp'] as _i3qku2tj.MvpEndpoint).pushLocation(
            session,
            params['update'],
          ),
        ),
        'trackRide': _is.MethodStreamConnector(
          name: 'trackRide',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            )
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call: (
            _is.Session session,
            Map<String, dynamic> params,
            Map<String, Stream> streamParams,
          ) =>
              (endpoints['mvp'] as _i3qku2tj.MvpEndpoint).trackRide(
            session,
            params['rideId'],
          ),
        ),
      },
    );
    connectors['ride'] = _is.EndpointConnector(
      name: 'ride',
      endpoint: endpoints['ride']!,
      methodConnectors: {
        'createRideOffer': _is.MethodConnector(
          name: 'createRideOffer',
          params: {
            'offer': _is.ParameterDescription(
              name: 'offer',
              type: _is.getType<_ib5vsnh2.RideOffer>(),
              nullable: false,
            )
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['ride'] as _irslfrr6.RideEndpoint).createRideOffer(
            session,
            params['offer'],
          ),
        ),
        'searchMatchingRides': _is.MethodConnector(
          name: 'searchMatchingRides',
          params: {
            'pickupLat': _is.ParameterDescription(
              name: 'pickupLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'pickupLng': _is.ParameterDescription(
              name: 'pickupLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropLat': _is.ParameterDescription(
              name: 'dropLat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dropLng': _is.ParameterDescription(
              name: 'dropLng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'preferredTime': _is.ParameterDescription(
              name: 'preferredTime',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'womenOnly': _is.ParameterDescription(
              name: 'womenOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['ride'] as _irslfrr6.RideEndpoint).searchMatchingRides(
            session,
            pickupLat: params['pickupLat'],
            pickupLng: params['pickupLng'],
            dropLat: params['dropLat'],
            dropLng: params['dropLng'],
            preferredTime: params['preferredTime'],
            womenOnly: params['womenOnly'],
          ),
        ),
      },
    );
  }
}
