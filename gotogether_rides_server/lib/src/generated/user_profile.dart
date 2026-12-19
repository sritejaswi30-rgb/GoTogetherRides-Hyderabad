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

abstract class UserProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserProfile._({
    this.id,
    required this.userInfoId,
    required this.phone,
    this.corporateEmail,
    bool? isCorporateVerified,
    this.dlNumber,
    this.rcNumber,
    bool? isKycVerified,
    required this.gender,
    this.vehicleType,
    this.vehicleModel,
    int? seatCapacity,
    bool? hasCommuterPass,
    this.passExpiry,
  })  : isCorporateVerified = isCorporateVerified ?? false,
        isKycVerified = isKycVerified ?? false,
        seatCapacity = seatCapacity ?? 1,
        hasCommuterPass = hasCommuterPass ?? false;

  factory UserProfile({
    int? id,
    required int userInfoId,
    required String phone,
    String? corporateEmail,
    bool? isCorporateVerified,
    String? dlNumber,
    String? rcNumber,
    bool? isKycVerified,
    required String gender,
    String? vehicleType,
    String? vehicleModel,
    int? seatCapacity,
    bool? hasCommuterPass,
    DateTime? passExpiry,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int?,
      userInfoId: jsonSerialization['userInfoId'] as int,
      phone: jsonSerialization['phone'] as String,
      corporateEmail: jsonSerialization['corporateEmail'] as String?,
      isCorporateVerified: jsonSerialization['isCorporateVerified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isCorporateVerified']),
      dlNumber: jsonSerialization['dlNumber'] as String?,
      rcNumber: jsonSerialization['rcNumber'] as String?,
      isKycVerified: jsonSerialization['isKycVerified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isKycVerified']),
      gender: jsonSerialization['gender'] as String,
      vehicleType: jsonSerialization['vehicleType'] as String?,
      vehicleModel: jsonSerialization['vehicleModel'] as String?,
      seatCapacity: jsonSerialization['seatCapacity'] as int?,
      hasCommuterPass: jsonSerialization['hasCommuterPass'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['hasCommuterPass']),
      passExpiry: jsonSerialization['passExpiry'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['passExpiry']),
    );
  }

  static final t = UserProfileTable();

  static const db = UserProfileRepository._();

  @override
  int? id;

  int userInfoId;

  String phone;

  String? corporateEmail;

  bool isCorporateVerified;

  String? dlNumber;

  String? rcNumber;

  bool isKycVerified;

  String gender;

  String? vehicleType;

  String? vehicleModel;

  int seatCapacity;

  bool hasCommuterPass;

  DateTime? passExpiry;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserProfile copyWith({
    int? id,
    int? userInfoId,
    String? phone,
    String? corporateEmail,
    bool? isCorporateVerified,
    String? dlNumber,
    String? rcNumber,
    bool? isKycVerified,
    String? gender,
    String? vehicleType,
    String? vehicleModel,
    int? seatCapacity,
    bool? hasCommuterPass,
    DateTime? passExpiry = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'userInfoId': userInfoId,
      'phone': phone,
      if (corporateEmail != null) 'corporateEmail': corporateEmail,
      'isCorporateVerified': isCorporateVerified,
      if (dlNumber != null) 'dlNumber': dlNumber,
      if (rcNumber != null) 'rcNumber': rcNumber,
      'isKycVerified': isKycVerified,
      'gender': gender,
      if (vehicleType != null) 'vehicleType': vehicleType,
      if (vehicleModel != null) 'vehicleModel': vehicleModel,
      'seatCapacity': seatCapacity,
      'hasCommuterPass': hasCommuterPass,
      if (passExpiry != null) 'passExpiry': passExpiry?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'userInfoId': userInfoId,
      'phone': phone,
      if (corporateEmail != null) 'corporateEmail': corporateEmail,
      'isCorporateVerified': isCorporateVerified,
      if (dlNumber != null) 'dlNumber': dlNumber,
      if (rcNumber != null) 'rcNumber': rcNumber,
      'isKycVerified': isKycVerified,
      'gender': gender,
      if (vehicleType != null) 'vehicleType': vehicleType,
      if (vehicleModel != null) 'vehicleModel': vehicleModel,
      'seatCapacity': seatCapacity,
      'hasCommuterPass': hasCommuterPass,
      if (passExpiry != null) 'passExpiry': passExpiry?.toJson(),
    };
  }

  static UserProfileInclude include() {
    return UserProfileInclude._();
  }

  static UserProfileIncludeList includeList({
    _is.WhereExpressionBuilder<UserProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    UserProfileInclude? include,
  }) {
    return UserProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required int userInfoId,
    required String phone,
    String? corporateEmail,
    bool? isCorporateVerified,
    String? dlNumber,
    String? rcNumber,
    bool? isKycVerified,
    required String gender,
    String? vehicleType,
    String? vehicleModel,
    int? seatCapacity,
    bool? hasCommuterPass,
    DateTime? passExpiry,
  }) : super._(
          id: id,
          userInfoId: userInfoId,
          phone: phone,
          corporateEmail: corporateEmail,
          isCorporateVerified: isCorporateVerified,
          dlNumber: dlNumber,
          rcNumber: rcNumber,
          isKycVerified: isKycVerified,
          gender: gender,
          vehicleType: vehicleType,
          vehicleModel: vehicleModel,
          seatCapacity: seatCapacity,
          hasCommuterPass: hasCommuterPass,
          passExpiry: passExpiry,
        );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    int? userInfoId,
    String? phone,
    Object? corporateEmail = _Undefined,
    bool? isCorporateVerified,
    Object? dlNumber = _Undefined,
    Object? rcNumber = _Undefined,
    bool? isKycVerified,
    String? gender,
    Object? vehicleType = _Undefined,
    Object? vehicleModel = _Undefined,
    int? seatCapacity,
    bool? hasCommuterPass,
    DateTime? passExpiry = const _is.$UndefinedDateTime(),
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      userInfoId: userInfoId ?? this.userInfoId,
      phone: phone ?? this.phone,
      corporateEmail:
          corporateEmail is String? ? corporateEmail : this.corporateEmail,
      isCorporateVerified: isCorporateVerified ?? this.isCorporateVerified,
      dlNumber: dlNumber is String? ? dlNumber : this.dlNumber,
      rcNumber: rcNumber is String? ? rcNumber : this.rcNumber,
      isKycVerified: isKycVerified ?? this.isKycVerified,
      gender: gender ?? this.gender,
      vehicleType: vehicleType is String? ? vehicleType : this.vehicleType,
      vehicleModel: vehicleModel is String? ? vehicleModel : this.vehicleModel,
      seatCapacity: seatCapacity ?? this.seatCapacity,
      hasCommuterPass: hasCommuterPass ?? this.hasCommuterPass,
      passExpiry:
          passExpiry is _is.UndefinedSentinel ? this.passExpiry : passExpiry,
    );
  }
}

class UserProfileUpdateTable extends _is.UpdateTable<UserProfileTable> {
  UserProfileUpdateTable(super.table);

  _is.ColumnValue<int, int> userInfoId(int value) => _is.ColumnValue(
        table.userInfoId,
        value,
      );

  _is.ColumnValue<String, String> phone(String value) => _is.ColumnValue(
        table.phone,
        value,
      );

  _is.ColumnValue<String, String> corporateEmail(String? value) =>
      _is.ColumnValue(
        table.corporateEmail,
        value,
      );

  _is.ColumnValue<bool, bool> isCorporateVerified(bool value) =>
      _is.ColumnValue(
        table.isCorporateVerified,
        value,
      );

  _is.ColumnValue<String, String> dlNumber(String? value) => _is.ColumnValue(
        table.dlNumber,
        value,
      );

  _is.ColumnValue<String, String> rcNumber(String? value) => _is.ColumnValue(
        table.rcNumber,
        value,
      );

  _is.ColumnValue<bool, bool> isKycVerified(bool value) => _is.ColumnValue(
        table.isKycVerified,
        value,
      );

  _is.ColumnValue<String, String> gender(String value) => _is.ColumnValue(
        table.gender,
        value,
      );

  _is.ColumnValue<String, String> vehicleType(String? value) => _is.ColumnValue(
        table.vehicleType,
        value,
      );

  _is.ColumnValue<String, String> vehicleModel(String? value) =>
      _is.ColumnValue(
        table.vehicleModel,
        value,
      );

  _is.ColumnValue<int, int> seatCapacity(int value) => _is.ColumnValue(
        table.seatCapacity,
        value,
      );

  _is.ColumnValue<bool, bool> hasCommuterPass(bool value) => _is.ColumnValue(
        table.hasCommuterPass,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> passExpiry(DateTime? value) =>
      _is.ColumnValue(
        table.passExpiry,
        value,
      );
}

class UserProfileTable extends _is.Table<int?> {
  UserProfileTable({super.tableRelation}) : super(tableName: 'user_profiles') {
    updateTable = UserProfileUpdateTable(this);
    userInfoId = _is.ColumnInt(
      'userInfoId',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    corporateEmail = _is.ColumnString(
      'corporateEmail',
      this,
    );
    isCorporateVerified = _is.ColumnBool(
      'isCorporateVerified',
      this,
      hasDefault: true,
    );
    dlNumber = _is.ColumnString(
      'dlNumber',
      this,
    );
    rcNumber = _is.ColumnString(
      'rcNumber',
      this,
    );
    isKycVerified = _is.ColumnBool(
      'isKycVerified',
      this,
      hasDefault: true,
    );
    gender = _is.ColumnString(
      'gender',
      this,
    );
    vehicleType = _is.ColumnString(
      'vehicleType',
      this,
    );
    vehicleModel = _is.ColumnString(
      'vehicleModel',
      this,
    );
    seatCapacity = _is.ColumnInt(
      'seatCapacity',
      this,
      hasDefault: true,
    );
    hasCommuterPass = _is.ColumnBool(
      'hasCommuterPass',
      this,
      hasDefault: true,
    );
    passExpiry = _is.ColumnDateTime(
      'passExpiry',
      this,
    );
  }

  late final UserProfileUpdateTable updateTable;

  late final _is.ColumnInt userInfoId;

  late final _is.ColumnString phone;

  late final _is.ColumnString corporateEmail;

  late final _is.ColumnBool isCorporateVerified;

  late final _is.ColumnString dlNumber;

  late final _is.ColumnString rcNumber;

  late final _is.ColumnBool isKycVerified;

  late final _is.ColumnString gender;

  late final _is.ColumnString vehicleType;

  late final _is.ColumnString vehicleModel;

  late final _is.ColumnInt seatCapacity;

  late final _is.ColumnBool hasCommuterPass;

  late final _is.ColumnDateTime passExpiry;

  @override
  List<_is.Column> get columns => [
        id,
        userInfoId,
        phone,
        corporateEmail,
        isCorporateVerified,
        dlNumber,
        rcNumber,
        isKycVerified,
        gender,
        vehicleType,
        vehicleModel,
        seatCapacity,
        hasCommuterPass,
        passExpiry,
      ];
}

class UserProfileInclude extends _is.IncludeObject {
  UserProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserProfile.t;
}

class UserProfileIncludeList extends _is.IncludeList {
  UserProfileIncludeList._({
    _is.WhereExpressionBuilder<UserProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserProfile.t;
}

class UserProfileRepository {
  const UserProfileRepository._();

  /// Returns a list of [UserProfile]s matching the given query parameters.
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
  Future<List<UserProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserProfile>(
      where: where?.call(UserProfile.t),
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserProfile.t`.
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
  _ida.Stream<List<UserProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserProfile>(
      where: where?.call(UserProfile.t),
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserProfile] matching the given query parameters.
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
  Future<UserProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserProfile>(
      where: where?.call(UserProfile.t),
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserProfile] by its [id] or null if no such row exists.
  Future<UserProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [UserProfile]s will have their `id` fields set.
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
  Future<List<UserProfile>> insert(
    _is.DatabaseSession session,
    List<UserProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserProfile] and returns the inserted row.
  ///
  /// The returned [UserProfile] will have its `id` field set.
  Future<UserProfile> insertRow(
    _is.DatabaseSession session,
    UserProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserProfile]s in the list and returns the resulting rows.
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
  /// The returned [UserProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserProfile>> upsert(
    _is.DatabaseSession session,
    List<UserProfile> rows, {
    required _is.ColumnSelections<UserProfileTable> conflictColumns,
    _is.ColumnSelections<UserProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<UserProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserProfile>(
      rows,
      conflictColumns: conflictColumns(UserProfile.t),
      updateColumns: updateColumns?.call(UserProfile.t),
      updateWhere: updateWhere?.call(UserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserProfile] and returns the resulting row.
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
  /// The returned [UserProfile] will have its `id` field set.
  Future<UserProfile?> upsertRow(
    _is.DatabaseSession session,
    UserProfile row, {
    required _is.ColumnSelections<UserProfileTable> conflictColumns,
    _is.ColumnSelections<UserProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<UserProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserProfile>(
      row,
      conflictColumns: conflictColumns(UserProfile.t),
      updateColumns: updateColumns?.call(UserProfile.t),
      updateWhere: updateWhere?.call(UserProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserProfile>> update(
    _is.DatabaseSession session,
    List<UserProfile> rows, {
    _is.ColumnSelections<UserProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserProfile>(
      rows,
      columns: columns?.call(UserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserProfile> updateRow(
    _is.DatabaseSession session,
    UserProfile row, {
    _is.ColumnSelections<UserProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserProfile>(
      row,
      columns: columns?.call(UserProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserProfile>(
      id,
      columnValues: columnValues(UserProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserProfile>(
      columnValues: columnValues(UserProfile.t.updateTable),
      where: where(UserProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserProfile]s in the list and returns the deleted rows.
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
  Future<List<UserProfile>> delete(
    _is.DatabaseSession session,
    List<UserProfile> rows, {
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserProfile>(
      rows,
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserProfile].
  Future<UserProfile> deleteRow(
    _is.DatabaseSession session,
    UserProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserProfile>(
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
  Future<List<UserProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserProfileTable> where,
    _is.OrderByBuilder<UserProfileTable>? orderBy,
    _is.OrderByListBuilder<UserProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserProfile>(
      where: where(UserProfile.t),
      orderBy: orderBy?.call(UserProfile.t),
      orderByList: orderByList?.call(UserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserProfile>(
      where: where?.call(UserProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserProfile>(
      where: where(UserProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
