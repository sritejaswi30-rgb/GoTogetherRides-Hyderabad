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

abstract class RideBooking
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
  })  : seatsBooked = seatsBooked ?? 1,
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

  static final t = RideBookingTable();

  static const db = RideBookingRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideBooking]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static RideBookingInclude include() {
    return RideBookingInclude._();
  }

  static RideBookingIncludeList includeList({
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    RideBookingInclude? include,
  }) {
    return RideBookingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class RideBookingUpdateTable extends _is.UpdateTable<RideBookingTable> {
  RideBookingUpdateTable(super.table);

  _is.ColumnValue<int, int> rideOfferId(int value) => _is.ColumnValue(
        table.rideOfferId,
        value,
      );

  _is.ColumnValue<int, int> passengerId(int value) => _is.ColumnValue(
        table.passengerId,
        value,
      );

  _is.ColumnValue<double, double> pickupLat(double value) => _is.ColumnValue(
        table.pickupLat,
        value,
      );

  _is.ColumnValue<double, double> pickupLng(double value) => _is.ColumnValue(
        table.pickupLng,
        value,
      );

  _is.ColumnValue<double, double> dropLat(double value) => _is.ColumnValue(
        table.dropLat,
        value,
      );

  _is.ColumnValue<double, double> dropLng(double value) => _is.ColumnValue(
        table.dropLng,
        value,
      );

  _is.ColumnValue<int, int> seatsBooked(int value) => _is.ColumnValue(
        table.seatsBooked,
        value,
      );

  _is.ColumnValue<double, double> baseFare(double value) => _is.ColumnValue(
        table.baseFare,
        value,
      );

  _is.ColumnValue<double, double> convenienceFee(double value) =>
      _is.ColumnValue(
        table.convenienceFee,
        value,
      );

  _is.ColumnValue<String, String> paymentStatus(String value) =>
      _is.ColumnValue(
        table.paymentStatus,
        value,
      );

  _is.ColumnValue<String, String> bookingStatus(String value) =>
      _is.ColumnValue(
        table.bookingStatus,
        value,
      );

  _is.ColumnValue<String, String> startOtp(String value) => _is.ColumnValue(
        table.startOtp,
        value,
      );
}

class RideBookingTable extends _is.Table<int?> {
  RideBookingTable({super.tableRelation}) : super(tableName: 'ride_bookings') {
    updateTable = RideBookingUpdateTable(this);
    rideOfferId = _is.ColumnInt(
      'rideOfferId',
      this,
    );
    passengerId = _is.ColumnInt(
      'passengerId',
      this,
    );
    pickupLat = _is.ColumnDouble(
      'pickupLat',
      this,
    );
    pickupLng = _is.ColumnDouble(
      'pickupLng',
      this,
    );
    dropLat = _is.ColumnDouble(
      'dropLat',
      this,
    );
    dropLng = _is.ColumnDouble(
      'dropLng',
      this,
    );
    seatsBooked = _is.ColumnInt(
      'seatsBooked',
      this,
      hasDefault: true,
    );
    baseFare = _is.ColumnDouble(
      'baseFare',
      this,
    );
    convenienceFee = _is.ColumnDouble(
      'convenienceFee',
      this,
    );
    paymentStatus = _is.ColumnString(
      'paymentStatus',
      this,
      hasDefault: true,
    );
    bookingStatus = _is.ColumnString(
      'bookingStatus',
      this,
      hasDefault: true,
    );
    startOtp = _is.ColumnString(
      'startOtp',
      this,
    );
  }

  late final RideBookingUpdateTable updateTable;

  late final _is.ColumnInt rideOfferId;

  late final _is.ColumnInt passengerId;

  late final _is.ColumnDouble pickupLat;

  late final _is.ColumnDouble pickupLng;

  late final _is.ColumnDouble dropLat;

  late final _is.ColumnDouble dropLng;

  late final _is.ColumnInt seatsBooked;

  late final _is.ColumnDouble baseFare;

  late final _is.ColumnDouble convenienceFee;

  late final _is.ColumnString paymentStatus;

  late final _is.ColumnString bookingStatus;

  late final _is.ColumnString startOtp;

  @override
  List<_is.Column> get columns => [
        id,
        rideOfferId,
        passengerId,
        pickupLat,
        pickupLng,
        dropLat,
        dropLng,
        seatsBooked,
        baseFare,
        convenienceFee,
        paymentStatus,
        bookingStatus,
        startOtp,
      ];
}

class RideBookingInclude extends _is.IncludeObject {
  RideBookingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideBooking.t;
}

class RideBookingIncludeList extends _is.IncludeList {
  RideBookingIncludeList._({
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideBooking.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideBooking.t;
}

class RideBookingRepository {
  const RideBookingRepository._();

  /// Returns a list of [RideBooking]s matching the given query parameters.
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
  Future<List<RideBooking>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideBooking>(
      where: where?.call(RideBooking.t),
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideBooking]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideBooking.t`.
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
  _ida.Stream<List<RideBooking>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideBooking>(
      where: where?.call(RideBooking.t),
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideBooking] matching the given query parameters.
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
  Future<RideBooking?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideBooking>(
      where: where?.call(RideBooking.t),
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideBooking] by its [id] or null if no such row exists.
  Future<RideBooking?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideBooking>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideBooking]s in the list and returns the inserted rows.
  ///
  /// The returned [RideBooking]s will have their `id` fields set.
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
  Future<List<RideBooking>> insert(
    _is.DatabaseSession session,
    List<RideBooking> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideBooking>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideBooking] and returns the inserted row.
  ///
  /// The returned [RideBooking] will have its `id` field set.
  Future<RideBooking> insertRow(
    _is.DatabaseSession session,
    RideBooking row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideBooking>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideBooking]s in the list and returns the resulting rows.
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
  /// The returned [RideBooking]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideBooking>> upsert(
    _is.DatabaseSession session,
    List<RideBooking> rows, {
    required _is.ColumnSelections<RideBookingTable> conflictColumns,
    _is.ColumnSelections<RideBookingTable>? updateColumns,
    _is.WhereExpressionBuilder<RideBookingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideBooking>(
      rows,
      conflictColumns: conflictColumns(RideBooking.t),
      updateColumns: updateColumns?.call(RideBooking.t),
      updateWhere: updateWhere?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideBooking] and returns the resulting row.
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
  /// The returned [RideBooking] will have its `id` field set.
  Future<RideBooking?> upsertRow(
    _is.DatabaseSession session,
    RideBooking row, {
    required _is.ColumnSelections<RideBookingTable> conflictColumns,
    _is.ColumnSelections<RideBookingTable>? updateColumns,
    _is.WhereExpressionBuilder<RideBookingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideBooking>(
      row,
      conflictColumns: conflictColumns(RideBooking.t),
      updateColumns: updateColumns?.call(RideBooking.t),
      updateWhere: updateWhere?.call(RideBooking.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideBooking]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideBooking>> update(
    _is.DatabaseSession session,
    List<RideBooking> rows, {
    _is.ColumnSelections<RideBookingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideBooking>(
      rows,
      columns: columns?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideBooking]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideBooking> updateRow(
    _is.DatabaseSession session,
    RideBooking row, {
    _is.ColumnSelections<RideBookingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideBooking>(
      row,
      columns: columns?.call(RideBooking.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideBooking] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideBooking?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideBookingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideBooking>(
      id,
      columnValues: columnValues(RideBooking.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideBooking]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideBooking>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideBookingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideBookingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideBooking>(
      columnValues: columnValues(RideBooking.t.updateTable),
      where: where(RideBooking.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideBooking]s in the list and returns the deleted rows.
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
  Future<List<RideBooking>> delete(
    _is.DatabaseSession session,
    List<RideBooking> rows, {
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideBooking>(
      rows,
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideBooking].
  Future<RideBooking> deleteRow(
    _is.DatabaseSession session,
    RideBooking row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideBooking>(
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
  Future<List<RideBooking>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideBookingTable> where,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideBooking>(
      where: where(RideBooking.t),
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideBooking>(
      where: where?.call(RideBooking.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideBooking] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideBookingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideBooking>(
      where: where(RideBooking.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
