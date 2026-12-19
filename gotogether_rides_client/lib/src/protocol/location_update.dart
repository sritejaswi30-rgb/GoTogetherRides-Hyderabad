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

abstract class LocationUpdate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LocationUpdate._({
    required this.rideId,
    required this.driverId,
    required this.lat,
    required this.lng,
    required this.heading,
    required this.timestamp,
  });

  factory LocationUpdate({
    required int rideId,
    required int driverId,
    required double lat,
    required double lng,
    required double heading,
    required DateTime timestamp,
  }) = _LocationUpdateImpl;

  factory LocationUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return LocationUpdate(
      rideId: jsonSerialization['rideId'] as int,
      driverId: jsonSerialization['driverId'] as int,
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lng: (jsonSerialization['lng'] as num).toDouble(),
      heading: (jsonSerialization['heading'] as num).toDouble(),
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  int rideId;

  int driverId;

  double lat;

  double lng;

  double heading;

  DateTime timestamp;

  /// Returns a shallow copy of this [LocationUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LocationUpdate copyWith({
    int? rideId,
    int? driverId,
    double? lat,
    double? lng,
    double? heading,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LocationUpdate',
      'rideId': rideId,
      'driverId': driverId,
      'lat': lat,
      'lng': lng,
      'heading': heading,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LocationUpdate',
      'rideId': rideId,
      'driverId': driverId,
      'lat': lat,
      'lng': lng,
      'heading': heading,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LocationUpdateImpl extends LocationUpdate {
  _LocationUpdateImpl({
    required int rideId,
    required int driverId,
    required double lat,
    required double lng,
    required double heading,
    required DateTime timestamp,
  }) : super._(
         rideId: rideId,
         driverId: driverId,
         lat: lat,
         lng: lng,
         heading: heading,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [LocationUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LocationUpdate copyWith({
    int? rideId,
    int? driverId,
    double? lat,
    double? lng,
    double? heading,
    DateTime? timestamp,
  }) {
    return LocationUpdate(
      rideId: rideId ?? this.rideId,
      driverId: driverId ?? this.driverId,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      heading: heading ?? this.heading,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
