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
import 'package:gotogether_rides_server/src/generated/ride_offer.dart'
    as _ib5vsnh2;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_server/serverpod_auth_server.dart' as _i1n3uhu0;
import 'location_update.dart' as _i9jp1pa3;
import 'ride_booking.dart' as _i5e2i8jy;
import 'ride_offer.dart' as _il3zjs1y;
import 'user_profile.dart' as _ir2mn8w1;
export 'location_update.dart';
export 'ride_booking.dart';
export 'ride_offer.dart';
export 'user_profile.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i9jp1pa3.LocationUpdate>,
          _is.getType<_i5e2i8jy.RideBooking>,
          _is.getType<_il3zjs1y.RideOffer>,
          _is.getType<_ir2mn8w1.UserProfile>,
          _is.getType<_i9jp1pa3.LocationUpdate?>,
          _is.getType<_i5e2i8jy.RideBooking?>,
          _is.getType<_il3zjs1y.RideOffer?>,
          _is.getType<_ir2mn8w1.UserProfile?>,
          _is.getType<Map<String, dynamic>>,
          _is.getType<dynamic>,
          _is.getType<List<_ib5vsnh2.RideOffer>>,
        ],
        modules: const [
          _i1n3uhu0.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'LocationUpdate',
          'RideBooking',
          'RideOffer',
          'UserProfile',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
        ..._ownTableDefinitions,
        ..._i1n3uhu0.Protocol().getOwnTableDefinitions(),
        ..._isp.Protocol.targetTableDefinitions,
      ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
        _isp.TableDefinition(
          name: 'ride_bookings',
          dartName: 'RideBooking',
          schema: 'public',
          module: 'gotogether_rides',
          columns: [
            _isp.ColumnDefinition(
              name: 'id',
              columnType: _isp.ColumnType.bigint,
              isNullable: false,
              dartType: 'int?',
              columnDefault: 'serial',
            ),
            _isp.ColumnDefinition(
              name: 'rideOfferId',
              columnType: _isp.ColumnType.bigint,
              isNullable: false,
              dartType: 'int',
            ),
            _isp.ColumnDefinition(
              name: 'passengerId',
              columnType: _isp.ColumnType.bigint,
              isNullable: false,
              dartType: 'int',
            ),
            _isp.ColumnDefinition(
              name: 'pickupLat',
              columnType: _isp.ColumnType.doublePrecision,
              isNullable: false,
              dartType: 'double',
            ),
            _isp.ColumnDefinition(
              name: 'pickupLng',
              columnType: _isp.ColumnType.doublePrecision,
              isNullable: false,
              dartType: 'double',
            ),
            _isp.ColumnDefinition(
              name: 'dropLat',
              columnType: _isp.ColumnType.doublePrecision,
              isNullable: false,
              dartType: 'double',
            ),
            _isp.ColumnDefinition(
              name: 'dropLng',
              columnType: _isp.ColumnType.doublePrecision,
              isNullable: false,
              dartType: 'double',
            ),
            _isp.ColumnDefinition(
              name: 'seatsBooked',
              columnType: _isp.ColumnType.bigint,
              isNullable: false,
              dartType: 'int',
              columnDefault: '1',
            ),
            _isp.ColumnDefinition(
              name: 'baseFare',
              columnType: _isp.ColumnType.doublePrecision,
              isNullable: false,
              dartType: 'double',
            ),
            _isp.ColumnDefinition(
              name: 'convenienceFee',
              columnType: _isp.ColumnType.doublePrecision,
              isNullable: false,
              dartType: 'double',
            ),
            _isp.ColumnDefinition(
              name: 'paymentStatus',
              columnType: _isp.ColumnType.text,
              isNullable: false,
              dartType: 'String',
              columnDefault: '\'pending\'',
            ),
            _isp.ColumnDefinition(
              name: 'bookingStatus',
              columnType: _isp.ColumnType.text,
              isNullable: false,
              dartType: 'String',
              columnDefault: '\'requested\'',
            ),
            _isp.ColumnDefinition(
              name: 'startOtp',
              columnType: _isp.ColumnType.text,
              isNullable: false,
              dartType: 'String',
            ),
          ],
          foreignKeys: [
            _isp.ForeignKeyDefinition(
              constraintName: 'ride_bookings_fk_0',
              columns: ['rideOfferId'],
              referenceTable: 'ride_offers',
              referenceTableSchema: 'public',
              referenceColumns: ['id'],
              onUpdate: _isp.ForeignKeyAction.noAction,
              onDelete: _isp.ForeignKeyAction.noAction,
              matchType: null,
            ),
            _isp.ForeignKeyDefinition(
              constraintName: 'ride_bookings_fk_1',
              columns: ['passengerId'],
              referenceTable: 'user_profiles',
              referenceTableSchema: 'public',
              referenceColumns: ['id'],
              onUpdate: _isp.ForeignKeyAction.noAction,
              onDelete: _isp.ForeignKeyAction.noAction,
              matchType: null,
            ),
          ],
          indexes: [],
          managed: true,
        ),
        _isp.TableDefinition(
          name: 'ride_offers',
          dartName: 'RideOffer',
          schema: 'public',
          module: 'gotogether_rides',
          columns: [
            _isp.ColumnDefinition(
              name: 'id',
              columnType: _isp.ColumnType.bigint,
              isNullable: false,
              dartType: 'int?',
              columnDefault: 'serial',
            ),
            _isp.ColumnDefinition(
              name: 'driverId',
              columnType: _isp.ColumnType.bigint,
              isNullable: false,
              dartType: 'int',
            ),
            _isp.ColumnDefinition(
              name: 'originName',
              columnType: _isp.ColumnType.text,
              isNullable: false,
              dartType: 'String',
            ),
            _isp.ColumnDefinition(
              name: 'originLat',
              columnType: _isp.ColumnType.doublePrecision,
              isNullable: false,
              dartType: 'double',
            ),
            _isp.ColumnDefinition(
              name: 'originLng',
              columnType: _isp.ColumnType.doublePrecision,
              isNullable: false,
              dartType: 'double',
            ),
            _isp.ColumnDefinition(
              name: 'destName',
              columnType: _isp.ColumnType.text,
              isNullable: false,
              dartType: 'String',
            ),
            _isp.ColumnDefinition(
              name: 'destLat',
              columnType: _isp.ColumnType.doublePrecision,
              isNullable: false,
              dartType: 'double',
            ),
            _isp.ColumnDefinition(
              name: 'destLng',
              columnType: _isp.ColumnType.doublePrecision,
              isNullable: false,
              dartType: 'double',
            ),
            _isp.ColumnDefinition(
              name: 'encodedPolyline',
              columnType: _isp.ColumnType.text,
              isNullable: false,
              dartType: 'String',
            ),
            _isp.ColumnDefinition(
              name: 'departureTime',
              columnType: _isp.ColumnType.timestampWithoutTimeZone,
              isNullable: false,
              dartType: 'DateTime',
            ),
            _isp.ColumnDefinition(
              name: 'availableSeats',
              columnType: _isp.ColumnType.bigint,
              isNullable: false,
              dartType: 'int',
            ),
            _isp.ColumnDefinition(
              name: 'pricePerSeat',
              columnType: _isp.ColumnType.doublePrecision,
              isNullable: false,
              dartType: 'double',
            ),
            _isp.ColumnDefinition(
              name: 'womenOnly',
              columnType: _isp.ColumnType.boolean,
              isNullable: false,
              dartType: 'bool',
              columnDefault: 'false',
            ),
            _isp.ColumnDefinition(
              name: 'status',
              columnType: _isp.ColumnType.text,
              isNullable: false,
              dartType: 'String',
              columnDefault: '\'scheduled\'',
            ),
          ],
          foreignKeys: [
            _isp.ForeignKeyDefinition(
              constraintName: 'ride_offers_fk_0',
              columns: ['driverId'],
              referenceTable: 'user_profiles',
              referenceTableSchema: 'public',
              referenceColumns: ['id'],
              onUpdate: _isp.ForeignKeyAction.noAction,
              onDelete: _isp.ForeignKeyAction.noAction,
              matchType: null,
            )
          ],
          indexes: [],
          managed: true,
        ),
        _isp.TableDefinition(
          name: 'user_profiles',
          dartName: 'UserProfile',
          schema: 'public',
          module: 'gotogether_rides',
          columns: [
            _isp.ColumnDefinition(
              name: 'id',
              columnType: _isp.ColumnType.bigint,
              isNullable: false,
              dartType: 'int?',
              columnDefault: 'serial',
            ),
            _isp.ColumnDefinition(
              name: 'userInfoId',
              columnType: _isp.ColumnType.bigint,
              isNullable: false,
              dartType: 'int',
            ),
            _isp.ColumnDefinition(
              name: 'phone',
              columnType: _isp.ColumnType.text,
              isNullable: false,
              dartType: 'String',
            ),
            _isp.ColumnDefinition(
              name: 'corporateEmail',
              columnType: _isp.ColumnType.text,
              isNullable: true,
              dartType: 'String?',
            ),
            _isp.ColumnDefinition(
              name: 'isCorporateVerified',
              columnType: _isp.ColumnType.boolean,
              isNullable: false,
              dartType: 'bool',
              columnDefault: 'false',
            ),
            _isp.ColumnDefinition(
              name: 'dlNumber',
              columnType: _isp.ColumnType.text,
              isNullable: true,
              dartType: 'String?',
            ),
            _isp.ColumnDefinition(
              name: 'rcNumber',
              columnType: _isp.ColumnType.text,
              isNullable: true,
              dartType: 'String?',
            ),
            _isp.ColumnDefinition(
              name: 'isKycVerified',
              columnType: _isp.ColumnType.boolean,
              isNullable: false,
              dartType: 'bool',
              columnDefault: 'false',
            ),
            _isp.ColumnDefinition(
              name: 'gender',
              columnType: _isp.ColumnType.text,
              isNullable: false,
              dartType: 'String',
            ),
            _isp.ColumnDefinition(
              name: 'vehicleType',
              columnType: _isp.ColumnType.text,
              isNullable: true,
              dartType: 'String?',
            ),
            _isp.ColumnDefinition(
              name: 'vehicleModel',
              columnType: _isp.ColumnType.text,
              isNullable: true,
              dartType: 'String?',
            ),
            _isp.ColumnDefinition(
              name: 'seatCapacity',
              columnType: _isp.ColumnType.bigint,
              isNullable: false,
              dartType: 'int',
              columnDefault: '1',
            ),
            _isp.ColumnDefinition(
              name: 'hasCommuterPass',
              columnType: _isp.ColumnType.boolean,
              isNullable: false,
              dartType: 'bool',
              columnDefault: 'false',
            ),
            _isp.ColumnDefinition(
              name: 'passExpiry',
              columnType: _isp.ColumnType.timestampWithoutTimeZone,
              isNullable: true,
              dartType: 'DateTime?',
            ),
          ],
          foreignKeys: [
            _isp.ForeignKeyDefinition(
              constraintName: 'user_profiles_fk_0',
              columns: ['userInfoId'],
              referenceTable: 'serverpod_user_info',
              referenceTableSchema: 'public',
              referenceColumns: ['id'],
              onUpdate: _isp.ForeignKeyAction.noAction,
              onDelete: _isp.ForeignKeyAction.noAction,
              matchType: null,
            )
          ],
          indexes: [],
          managed: true,
        ),
      ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_i9jp1pa3.LocationUpdate?>()) {
      return (data != null ? _i9jp1pa3.LocationUpdate.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i5e2i8jy.RideBooking?>()) {
      return (data != null ? _i5e2i8jy.RideBooking.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_il3zjs1y.RideOffer?>()) {
      return (data != null ? _il3zjs1y.RideOffer.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == Map<String, dynamic>) {
      return (data as Map).map((k, v) =>
          MapEntry(deserialize<String>(k), deserialize<dynamic>(v))) as T;
    }
    if (t == dynamic) {
      return deserializeDynamicFieldValue(data) as T;
    }
    if (t == List<_ib5vsnh2.RideOffer>) {
      return (data as List)
          .map((e) => deserialize<_ib5vsnh2.RideOffer>(e))
          .toList() as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i9jp1pa3.LocationUpdate => 'LocationUpdate',
      _i5e2i8jy.RideBooking => 'RideBooking',
      _il3zjs1y.RideOffer => 'RideOffer',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ => null
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String)
          .replaceFirst('gotogether_rides.', '');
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
    className = _i1n3uhu0.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod_auth.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _i1n3uhu0.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(15),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _i1n3uhu0.Protocol().registerHostProtocol('gotogether_rides', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _i1n3uhu0.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i5e2i8jy.RideBooking:
        return _i5e2i8jy.RideBooking.t;
      case _il3zjs1y.RideOffer:
        return _il3zjs1y.RideOffer.t;
      case _ir2mn8w1.UserProfile:
        return _ir2mn8w1.UserProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _i1n3uhu0.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
