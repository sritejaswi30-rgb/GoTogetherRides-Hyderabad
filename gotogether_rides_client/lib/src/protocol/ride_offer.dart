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

abstract class RideOffer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideOffer._({
    this.id,
    required this.driverId,
    required this.originName,
    required this.originLat,
    required this.originLng,
    required this.destName,
    required this.destLat,
    required this.destLng,
    required this.encodedPolyline,
    required this.departureTime,
    required this.availableSeats,
    required this.pricePerSeat,
    bool? womenOnly,
    String? status,
  }) : womenOnly = womenOnly ?? false,
       status = status ?? 'scheduled';

  factory RideOffer({
    int? id,
    required int driverId,
    required String originName,
    required double originLat,
    required double originLng,
    required String destName,
    required double destLat,
    required double destLng,
    required String encodedPolyline,
    required DateTime departureTime,
    required int availableSeats,
    required double pricePerSeat,
    bool? womenOnly,
    String? status,
  }) = _RideOfferImpl;

  factory RideOffer.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideOffer(
      id: jsonSerialization['id'] as int?,
      driverId: jsonSerialization['driverId'] as int,
      originName: jsonSerialization['originName'] as String,
      originLat: (jsonSerialization['originLat'] as num).toDouble(),
      originLng: (jsonSerialization['originLng'] as num).toDouble(),
      destName: jsonSerialization['destName'] as String,
      destLat: (jsonSerialization['destLat'] as num).toDouble(),
      destLng: (jsonSerialization['destLng'] as num).toDouble(),
      encodedPolyline: jsonSerialization['encodedPolyline'] as String,
      departureTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureTime'],
      ),
      availableSeats: jsonSerialization['availableSeats'] as int,
      pricePerSeat: (jsonSerialization['pricePerSeat'] as num).toDouble(),
      womenOnly: jsonSerialization['womenOnly'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['womenOnly']),
      status: jsonSerialization['status'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int driverId;

  String originName;

  double originLat;

  double originLng;

  String destName;

  double destLat;

  double destLng;

  String encodedPolyline;

  DateTime departureTime;

  int availableSeats;

  double pricePerSeat;

  bool womenOnly;

  String status;

  /// Returns a shallow copy of this [RideOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideOffer copyWith({
    int? id,
    int? driverId,
    String? originName,
    double? originLat,
    double? originLng,
    String? destName,
    double? destLat,
    double? destLng,
    String? encodedPolyline,
    DateTime? departureTime,
    int? availableSeats,
    double? pricePerSeat,
    bool? womenOnly,
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideOffer',
      if (id != null) 'id': id,
      'driverId': driverId,
      'originName': originName,
      'originLat': originLat,
      'originLng': originLng,
      'destName': destName,
      'destLat': destLat,
      'destLng': destLng,
      'encodedPolyline': encodedPolyline,
      'departureTime': departureTime.toJson(),
      'availableSeats': availableSeats,
      'pricePerSeat': pricePerSeat,
      'womenOnly': womenOnly,
      'status': status,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideOffer',
      if (id != null) 'id': id,
      'driverId': driverId,
      'originName': originName,
      'originLat': originLat,
      'originLng': originLng,
      'destName': destName,
      'destLat': destLat,
      'destLng': destLng,
      'encodedPolyline': encodedPolyline,
      'departureTime': departureTime.toJson(),
      'availableSeats': availableSeats,
      'pricePerSeat': pricePerSeat,
      'womenOnly': womenOnly,
      'status': status,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideOfferImpl extends RideOffer {
  _RideOfferImpl({
    int? id,
    required int driverId,
    required String originName,
    required double originLat,
    required double originLng,
    required String destName,
    required double destLat,
    required double destLng,
    required String encodedPolyline,
    required DateTime departureTime,
    required int availableSeats,
    required double pricePerSeat,
    bool? womenOnly,
    String? status,
  }) : super._(
         id: id,
         driverId: driverId,
         originName: originName,
         originLat: originLat,
         originLng: originLng,
         destName: destName,
         destLat: destLat,
         destLng: destLng,
         encodedPolyline: encodedPolyline,
         departureTime: departureTime,
         availableSeats: availableSeats,
         pricePerSeat: pricePerSeat,
         womenOnly: womenOnly,
         status: status,
       );

  /// Returns a shallow copy of this [RideOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideOffer copyWith({
    Object? id = _Undefined,
    int? driverId,
    String? originName,
    double? originLat,
    double? originLng,
    String? destName,
    double? destLat,
    double? destLng,
    String? encodedPolyline,
    DateTime? departureTime,
    int? availableSeats,
    double? pricePerSeat,
    bool? womenOnly,
    String? status,
  }) {
    return RideOffer(
      id: id is int? ? id : this.id,
      driverId: driverId ?? this.driverId,
      originName: originName ?? this.originName,
      originLat: originLat ?? this.originLat,
      originLng: originLng ?? this.originLng,
      destName: destName ?? this.destName,
      destLat: destLat ?? this.destLat,
      destLng: destLng ?? this.destLng,
      encodedPolyline: encodedPolyline ?? this.encodedPolyline,
      departureTime: departureTime ?? this.departureTime,
      availableSeats: availableSeats ?? this.availableSeats,
      pricePerSeat: pricePerSeat ?? this.pricePerSeat,
      womenOnly: womenOnly ?? this.womenOnly,
      status: status ?? this.status,
    );
  }
}
