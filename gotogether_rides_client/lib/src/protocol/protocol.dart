/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:gotogether_rides_client/src/protocol/ride_offer.dart'
    as _iwqglswz;
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i312scxx;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'location_update.dart' as _i9jp1pa3;
import 'ride_booking.dart' as _i5e2i8jy;
import 'ride_offer.dart' as _il3zjs1y;
import 'user_profile.dart' as _ir2mn8w1;
export 'location_update.dart';
export 'ride_booking.dart';
export 'ride_offer.dart';
export 'user_profile.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i9jp1pa3.LocationUpdate>,
          _isc.getType<_i5e2i8jy.RideBooking>,
          _isc.getType<_il3zjs1y.RideOffer>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_i9jp1pa3.LocationUpdate?>,
          _isc.getType<_i5e2i8jy.RideBooking?>,
          _isc.getType<_il3zjs1y.RideOffer?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<Map<String, dynamic>>,
          _isc.getType<dynamic>,
          _isc.getType<List<_iwqglswz.RideOffer>>,
        ],
        modules: const [_i312scxx.Protocol.new],
        classNames: const [
          'LocationUpdate',
          'RideBooking',
          'RideOffer',
          'UserProfile',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(dynamic data, [Type? t]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i9jp1pa3.LocationUpdate) {
      return _i9jp1pa3.LocationUpdate.fromJson(data) as T;
    }
    if (t == _i5e2i8jy.RideBooking) {
      return _i5e2i8jy.RideBooking.fromJson(data) as T;
    }
    if (t == _il3zjs1y.RideOffer) {
      return _il3zjs1y.RideOffer.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_i9jp1pa3.LocationUpdate?>()) {
      return (data != null ? _i9jp1pa3.LocationUpdate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i5e2i8jy.RideBooking?>()) {
      return (data != null ? _i5e2i8jy.RideBooking.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_il3zjs1y.RideOffer?>()) {
      return (data != null ? _il3zjs1y.RideOffer.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == Map<String, dynamic>) {
      return (data as Map).map(
        (k, v) => MapEntry(deserialize<String>(k), deserialize<dynamic>(v)),
      ) as T;
    }
    if (t == dynamic) {
      return deserializeDynamicFieldValue(data) as T;
    }
    if (t == List<_iwqglswz.RideOffer>) {
      return (data as List)
              .map((e) => deserialize<_iwqglswz.RideOffer>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i9jp1pa3.LocationUpdate => 'LocationUpdate',
      _i5e2i8jy.RideBooking => 'RideBooking',
      _il3zjs1y.RideOffer => 'RideOffer',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'gotogether_rides.',
        '',
      );
    }

    switch (data) {
      case _i9jp1pa3.LocationUpdate():
        return 'LocationUpdate';
      case _i5e2i8jy.RideBooking():
        return 'RideBooking';
      case _il3zjs1y.RideOffer():
        return 'RideOffer';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
    }
    className = _i312scxx.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod_auth.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'LocationUpdate') {
      return deserialize<_i9jp1pa3.LocationUpdate>(data['data']);
    }
    if (dataClassName == 'RideBooking') {
      return deserialize<_i5e2i8jy.RideBooking>(data['data']);
    }
    if (dataClassName == 'RideOffer') {
      return deserialize<_il3zjs1y.RideOffer>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth.')) {
      return _i312scxx.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(15),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _i312scxx.Protocol().registerHostProtocol('gotogether_rides', this);
  }

  @override
  String getModuleName() => 'gotogether_rides';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i312scxx.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
