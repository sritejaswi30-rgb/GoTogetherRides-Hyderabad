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
import 'package:serverpod/serverpod.dart' as _is;

abstract class RideOffer
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
  })  : womenOnly = womenOnly ?? false,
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
      departureTime: _is.DateTimeJsonExtension.fromJson(
          jsonSerialization['departureTime']),
      availableSeats: jsonSerialization['availableSeats'] as int,
      pricePerSeat: (jsonSerialization['pricePerSeat'] as num).toDouble(),
      womenOnly: jsonSerialization['womenOnly'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['womenOnly']),
      status: jsonSerialization['status'] as String?,
    );
  }

  static final t = RideOfferTable();

  static const db = RideOfferRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideOffer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static RideOfferInclude include() {
    return RideOfferInclude._();
  }

  static RideOfferIncludeList includeList({
    _is.WhereExpressionBuilder<RideOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideOfferTable>? orderBy,
    _is.OrderByListBuilder<RideOfferTable>? orderByList,
    RideOfferInclude? include,
  }) {
    return RideOfferIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideOffer.t),
      orderByList: orderByList?.call(RideOffer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class RideOfferUpdateTable extends _is.UpdateTable<RideOfferTable> {
  RideOfferUpdateTable(super.table);

  _is.ColumnValue<int, int> driverId(int value) => _is.ColumnValue(
        table.driverId,
        value,
      );

  _is.ColumnValue<String, String> originName(String value) => _is.ColumnValue(
        table.originName,
        value,
      );

  _is.ColumnValue<double, double> originLat(double value) => _is.ColumnValue(
        table.originLat,
        value,
      );

  _is.ColumnValue<double, double> originLng(double value) => _is.ColumnValue(
        table.originLng,
        value,
      );

  _is.ColumnValue<String, String> destName(String value) => _is.ColumnValue(
        table.destName,
        value,
      );

  _is.ColumnValue<double, double> destLat(double value) => _is.ColumnValue(
        table.destLat,
        value,
      );

  _is.ColumnValue<double, double> destLng(double value) => _is.ColumnValue(
        table.destLng,
        value,
      );

  _is.ColumnValue<String, String> encodedPolyline(String value) =>
      _is.ColumnValue(
        table.encodedPolyline,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> departureTime(DateTime value) =>
      _is.ColumnValue(
        table.departureTime,
        value,
      );

  _is.ColumnValue<int, int> availableSeats(int value) => _is.ColumnValue(
        table.availableSeats,
        value,
      );

  _is.ColumnValue<double, double> pricePerSeat(double value) => _is.ColumnValue(
        table.pricePerSeat,
        value,
      );

  _is.ColumnValue<bool, bool> womenOnly(bool value) => _is.ColumnValue(
        table.womenOnly,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
        table.status,
        value,
      );
}

class RideOfferTable extends _is.Table<int?> {
  RideOfferTable({super.tableRelation}) : super(tableName: 'ride_offers') {
    updateTable = RideOfferUpdateTable(this);
    driverId = _is.ColumnInt(
      'driverId',
      this,
    );
    originName = _is.ColumnString(
      'originName',
      this,
    );
    originLat = _is.ColumnDouble(
      'originLat',
      this,
    );
    originLng = _is.ColumnDouble(
      'originLng',
      this,
    );
    destName = _is.ColumnString(
      'destName',
      this,
    );
    destLat = _is.ColumnDouble(
      'destLat',
      this,
    );
    destLng = _is.ColumnDouble(
      'destLng',
      this,
    );
    encodedPolyline = _is.ColumnString(
      'encodedPolyline',
      this,
    );
    departureTime = _is.ColumnDateTime(
      'departureTime',
      this,
    );
    availableSeats = _is.ColumnInt(
      'availableSeats',
      this,
    );
    pricePerSeat = _is.ColumnDouble(
      'pricePerSeat',
      this,
    );
    womenOnly = _is.ColumnBool(
      'womenOnly',
      this,
      hasDefault: true,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
  }

  late final RideOfferUpdateTable updateTable;

  late final _is.ColumnInt driverId;

  late final _is.ColumnString originName;

  late final _is.ColumnDouble originLat;

  late final _is.ColumnDouble originLng;

  late final _is.ColumnString destName;

  late final _is.ColumnDouble destLat;

  late final _is.ColumnDouble destLng;

  late final _is.ColumnString encodedPolyline;

  late final _is.ColumnDateTime departureTime;

  late final _is.ColumnInt availableSeats;

  late final _is.ColumnDouble pricePerSeat;

  late final _is.ColumnBool womenOnly;

  late final _is.ColumnString status;

  @override
  List<_is.Column> get columns => [
        id,
        driverId,
        originName,
        originLat,
        originLng,
        destName,
        destLat,
        destLng,
        encodedPolyline,
        departureTime,
        availableSeats,
        pricePerSeat,
        womenOnly,
        status,
      ];
}

class RideOfferInclude extends _is.IncludeObject {
  RideOfferInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideOffer.t;
}

class RideOfferIncludeList extends _is.IncludeList {
  RideOfferIncludeList._({
    _is.WhereExpressionBuilder<RideOfferTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideOffer.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideOffer.t;
}

class RideOfferRepository {
  const RideOfferRepository._();

  /// Returns a list of [RideOffer]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<RideOffer>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideOfferTable>? orderBy,
    _is.OrderByListBuilder<RideOfferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideOffer>(
      where: where?.call(RideOffer.t),
      orderBy: orderBy?.call(RideOffer.t),
      orderByList: orderByList?.call(RideOffer.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideOffer]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `RideOffer.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<RideOffer>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideOfferTable>? orderBy,
    _is.OrderByListBuilder<RideOfferTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideOffer>(
      where: where?.call(RideOffer.t),
      orderBy: orderBy?.call(RideOffer.t),
      orderByList: orderByList?.call(RideOffer.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideOffer] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<RideOffer?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideOfferTable>? where,
    int? offset,
    _is.OrderByBuilder<RideOfferTable>? orderBy,
    _is.OrderByListBuilder<RideOfferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideOffer>(
      where: where?.call(RideOffer.t),
      orderBy: orderBy?.call(RideOffer.t),
      orderByList: orderByList?.call(RideOffer.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideOffer] by its [id] or null if no such row exists.
  Future<RideOffer?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideOffer>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideOffer]s in the list and returns the inserted rows.
  ///
  /// The returned [RideOffer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideOffer>> insert(
    _is.DatabaseSession session,
    List<RideOffer> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideOffer>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideOffer] and returns the inserted row.
  ///
  /// The returned [RideOffer] will have its `id` field set.
  Future<RideOffer> insertRow(
    _is.DatabaseSession session,
    RideOffer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideOffer>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideOffer]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [RideOffer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideOffer>> upsert(
    _is.DatabaseSession session,
    List<RideOffer> rows, {
    required _is.ColumnSelections<RideOfferTable> conflictColumns,
    _is.ColumnSelections<RideOfferTable>? updateColumns,
    _is.WhereExpressionBuilder<RideOfferTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideOffer>(
      rows,
      conflictColumns: conflictColumns(RideOffer.t),
      updateColumns: updateColumns?.call(RideOffer.t),
      updateWhere: updateWhere?.call(RideOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideOffer] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [RideOffer] will have its `id` field set.
  Future<RideOffer?> upsertRow(
    _is.DatabaseSession session,
    RideOffer row, {
    required _is.ColumnSelections<RideOfferTable> conflictColumns,
    _is.ColumnSelections<RideOfferTable>? updateColumns,
    _is.WhereExpressionBuilder<RideOfferTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideOffer>(
      row,
      conflictColumns: conflictColumns(RideOffer.t),
      updateColumns: updateColumns?.call(RideOffer.t),
      updateWhere: updateWhere?.call(RideOffer.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideOffer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideOffer>> update(
    _is.DatabaseSession session,
    List<RideOffer> rows, {
    _is.ColumnSelections<RideOfferTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideOffer>(
      rows,
      columns: columns?.call(RideOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideOffer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideOffer> updateRow(
    _is.DatabaseSession session,
    RideOffer row, {
    _is.ColumnSelections<RideOfferTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideOffer>(
      row,
      columns: columns?.call(RideOffer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideOffer] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideOffer?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideOfferUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideOffer>(
      id,
      columnValues: columnValues(RideOffer.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideOffer]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideOffer>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideOfferUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideOfferTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideOfferTable>? orderBy,
    _is.OrderByListBuilder<RideOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideOffer>(
      columnValues: columnValues(RideOffer.t.updateTable),
      where: where(RideOffer.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideOffer.t),
      orderByList: orderByList?.call(RideOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideOffer]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideOffer>> delete(
    _is.DatabaseSession session,
    List<RideOffer> rows, {
    _is.OrderByBuilder<RideOfferTable>? orderBy,
    _is.OrderByListBuilder<RideOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideOffer>(
      rows,
      orderBy: orderBy?.call(RideOffer.t),
      orderByList: orderByList?.call(RideOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideOffer].
  Future<RideOffer> deleteRow(
    _is.DatabaseSession session,
    RideOffer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideOffer>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideOffer>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideOfferTable> where,
    _is.OrderByBuilder<RideOfferTable>? orderBy,
    _is.OrderByListBuilder<RideOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideOffer>(
      where: where(RideOffer.t),
      orderBy: orderBy?.call(RideOffer.t),
      orderByList: orderByList?.call(RideOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideOfferTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideOffer>(
      where: where?.call(RideOffer.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideOffer] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideOfferTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideOffer>(
      where: where(RideOffer.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
