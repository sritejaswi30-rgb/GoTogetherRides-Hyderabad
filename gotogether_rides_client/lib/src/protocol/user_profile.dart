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

abstract class UserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
  }) : isCorporateVerified = isCorporateVerified ?? false,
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
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isCorporateVerified'],
            ),
      dlNumber: jsonSerialization['dlNumber'] as String?,
      rcNumber: jsonSerialization['rcNumber'] as String?,
      isKycVerified: jsonSerialization['isKycVerified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isKycVerified']),
      gender: jsonSerialization['gender'] as String,
      vehicleType: jsonSerialization['vehicleType'] as String?,
      vehicleModel: jsonSerialization['vehicleModel'] as String?,
      seatCapacity: jsonSerialization['seatCapacity'] as int?,
      hasCommuterPass: jsonSerialization['hasCommuterPass'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['hasCommuterPass'],
            ),
      passExpiry: jsonSerialization['passExpiry'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['passExpiry'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? passExpiry = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? passExpiry = const _isc.$UndefinedDateTime(),
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      userInfoId: userInfoId ?? this.userInfoId,
      phone: phone ?? this.phone,
      corporateEmail: corporateEmail is String?
          ? corporateEmail
          : this.corporateEmail,
      isCorporateVerified: isCorporateVerified ?? this.isCorporateVerified,
      dlNumber: dlNumber is String? ? dlNumber : this.dlNumber,
      rcNumber: rcNumber is String? ? rcNumber : this.rcNumber,
      isKycVerified: isKycVerified ?? this.isKycVerified,
      gender: gender ?? this.gender,
      vehicleType: vehicleType is String? ? vehicleType : this.vehicleType,
      vehicleModel: vehicleModel is String? ? vehicleModel : this.vehicleModel,
      seatCapacity: seatCapacity ?? this.seatCapacity,
      hasCommuterPass: hasCommuterPass ?? this.hasCommuterPass,
      passExpiry: passExpiry is _isc.UndefinedSentinel
          ? this.passExpiry
          : passExpiry,
    );
  }
}
