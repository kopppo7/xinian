// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'soothsaying_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SoothsayingDetail _$SoothsayingDetailFromJson(Map<String, dynamic> json) {
  return _SoothsayingDetail.fromJson(json);
}

/// @nodoc
mixin _$SoothsayingDetail {
  @JsonKey(name: "birthday")
  String get birthday => throw _privateConstructorUsedError;
  @JsonKey(name: "create_time")
  String? get createTime => throw _privateConstructorUsedError;
  @JsonKey(name: "create_user_id")
  int? get createUserId => throw _privateConstructorUsedError;
  @JsonKey(name: "create_user_name")
  String? get createUserName => throw _privateConstructorUsedError;
  @JsonKey(name: "gender")
  String get gender => throw _privateConstructorUsedError;
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "update_time")
  String? get updateTime => throw _privateConstructorUsedError;
  @JsonKey(name: "update_user_id")
  int? get updateUserId => throw _privateConstructorUsedError;
  @JsonKey(name: "update_user_name")
  String? get updateUserName => throw _privateConstructorUsedError;

  /// Serializes this SoothsayingDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SoothsayingDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SoothsayingDetailCopyWith<SoothsayingDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SoothsayingDetailCopyWith<$Res> {
  factory $SoothsayingDetailCopyWith(
          SoothsayingDetail value, $Res Function(SoothsayingDetail) then) =
      _$SoothsayingDetailCopyWithImpl<$Res, SoothsayingDetail>;
  @useResult
  $Res call(
      {@JsonKey(name: "birthday") String birthday,
      @JsonKey(name: "create_time") String? createTime,
      @JsonKey(name: "create_user_id") int? createUserId,
      @JsonKey(name: "create_user_name") String? createUserName,
      @JsonKey(name: "gender") String gender,
      @JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "update_time") String? updateTime,
      @JsonKey(name: "update_user_id") int? updateUserId,
      @JsonKey(name: "update_user_name") String? updateUserName});
}

/// @nodoc
class _$SoothsayingDetailCopyWithImpl<$Res, $Val extends SoothsayingDetail>
    implements $SoothsayingDetailCopyWith<$Res> {
  _$SoothsayingDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SoothsayingDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? birthday = null,
    Object? createTime = freezed,
    Object? createUserId = freezed,
    Object? createUserName = freezed,
    Object? gender = null,
    Object? id = null,
    Object? name = null,
    Object? updateTime = freezed,
    Object? updateUserId = freezed,
    Object? updateUserName = freezed,
  }) {
    return _then(_value.copyWith(
      birthday: null == birthday
          ? _value.birthday
          : birthday // ignore: cast_nullable_to_non_nullable
              as String,
      createTime: freezed == createTime
          ? _value.createTime
          : createTime // ignore: cast_nullable_to_non_nullable
              as String?,
      createUserId: freezed == createUserId
          ? _value.createUserId
          : createUserId // ignore: cast_nullable_to_non_nullable
              as int?,
      createUserName: freezed == createUserName
          ? _value.createUserName
          : createUserName // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      updateTime: freezed == updateTime
          ? _value.updateTime
          : updateTime // ignore: cast_nullable_to_non_nullable
              as String?,
      updateUserId: freezed == updateUserId
          ? _value.updateUserId
          : updateUserId // ignore: cast_nullable_to_non_nullable
              as int?,
      updateUserName: freezed == updateUserName
          ? _value.updateUserName
          : updateUserName // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SoothsayingDetailImplCopyWith<$Res>
    implements $SoothsayingDetailCopyWith<$Res> {
  factory _$$SoothsayingDetailImplCopyWith(_$SoothsayingDetailImpl value,
          $Res Function(_$SoothsayingDetailImpl) then) =
      __$$SoothsayingDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "birthday") String birthday,
      @JsonKey(name: "create_time") String? createTime,
      @JsonKey(name: "create_user_id") int? createUserId,
      @JsonKey(name: "create_user_name") String? createUserName,
      @JsonKey(name: "gender") String gender,
      @JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "update_time") String? updateTime,
      @JsonKey(name: "update_user_id") int? updateUserId,
      @JsonKey(name: "update_user_name") String? updateUserName});
}

/// @nodoc
class __$$SoothsayingDetailImplCopyWithImpl<$Res>
    extends _$SoothsayingDetailCopyWithImpl<$Res, _$SoothsayingDetailImpl>
    implements _$$SoothsayingDetailImplCopyWith<$Res> {
  __$$SoothsayingDetailImplCopyWithImpl(_$SoothsayingDetailImpl _value,
      $Res Function(_$SoothsayingDetailImpl) _then)
      : super(_value, _then);

  /// Create a copy of SoothsayingDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? birthday = null,
    Object? createTime = freezed,
    Object? createUserId = freezed,
    Object? createUserName = freezed,
    Object? gender = null,
    Object? id = null,
    Object? name = null,
    Object? updateTime = freezed,
    Object? updateUserId = freezed,
    Object? updateUserName = freezed,
  }) {
    return _then(_$SoothsayingDetailImpl(
      birthday: null == birthday
          ? _value.birthday
          : birthday // ignore: cast_nullable_to_non_nullable
              as String,
      createTime: freezed == createTime
          ? _value.createTime
          : createTime // ignore: cast_nullable_to_non_nullable
              as String?,
      createUserId: freezed == createUserId
          ? _value.createUserId
          : createUserId // ignore: cast_nullable_to_non_nullable
              as int?,
      createUserName: freezed == createUserName
          ? _value.createUserName
          : createUserName // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      updateTime: freezed == updateTime
          ? _value.updateTime
          : updateTime // ignore: cast_nullable_to_non_nullable
              as String?,
      updateUserId: freezed == updateUserId
          ? _value.updateUserId
          : updateUserId // ignore: cast_nullable_to_non_nullable
              as int?,
      updateUserName: freezed == updateUserName
          ? _value.updateUserName
          : updateUserName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SoothsayingDetailImpl implements _SoothsayingDetail {
  const _$SoothsayingDetailImpl(
      {@JsonKey(name: "birthday") required this.birthday,
      @JsonKey(name: "create_time") this.createTime,
      @JsonKey(name: "create_user_id") this.createUserId,
      @JsonKey(name: "create_user_name") this.createUserName,
      @JsonKey(name: "gender") required this.gender,
      @JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "update_time") this.updateTime,
      @JsonKey(name: "update_user_id") this.updateUserId,
      @JsonKey(name: "update_user_name") this.updateUserName});

  factory _$SoothsayingDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$SoothsayingDetailImplFromJson(json);

  @override
  @JsonKey(name: "birthday")
  final String birthday;
  @override
  @JsonKey(name: "create_time")
  final String? createTime;
  @override
  @JsonKey(name: "create_user_id")
  final int? createUserId;
  @override
  @JsonKey(name: "create_user_name")
  final String? createUserName;
  @override
  @JsonKey(name: "gender")
  final String gender;
  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "update_time")
  final String? updateTime;
  @override
  @JsonKey(name: "update_user_id")
  final int? updateUserId;
  @override
  @JsonKey(name: "update_user_name")
  final String? updateUserName;

  @override
  String toString() {
    return 'SoothsayingDetail(birthday: $birthday, createTime: $createTime, createUserId: $createUserId, createUserName: $createUserName, gender: $gender, id: $id, name: $name, updateTime: $updateTime, updateUserId: $updateUserId, updateUserName: $updateUserName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SoothsayingDetailImpl &&
            (identical(other.birthday, birthday) ||
                other.birthday == birthday) &&
            (identical(other.createTime, createTime) ||
                other.createTime == createTime) &&
            (identical(other.createUserId, createUserId) ||
                other.createUserId == createUserId) &&
            (identical(other.createUserName, createUserName) ||
                other.createUserName == createUserName) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.updateTime, updateTime) ||
                other.updateTime == updateTime) &&
            (identical(other.updateUserId, updateUserId) ||
                other.updateUserId == updateUserId) &&
            (identical(other.updateUserName, updateUserName) ||
                other.updateUserName == updateUserName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      birthday,
      createTime,
      createUserId,
      createUserName,
      gender,
      id,
      name,
      updateTime,
      updateUserId,
      updateUserName);

  /// Create a copy of SoothsayingDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SoothsayingDetailImplCopyWith<_$SoothsayingDetailImpl> get copyWith =>
      __$$SoothsayingDetailImplCopyWithImpl<_$SoothsayingDetailImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SoothsayingDetailImplToJson(
      this,
    );
  }
}

abstract class _SoothsayingDetail implements SoothsayingDetail {
  const factory _SoothsayingDetail(
          {@JsonKey(name: "birthday") required final String birthday,
          @JsonKey(name: "create_time") final String? createTime,
          @JsonKey(name: "create_user_id") final int? createUserId,
          @JsonKey(name: "create_user_name") final String? createUserName,
          @JsonKey(name: "gender") required final String gender,
          @JsonKey(name: "id") required final int id,
          @JsonKey(name: "name") required final String name,
          @JsonKey(name: "update_time") final String? updateTime,
          @JsonKey(name: "update_user_id") final int? updateUserId,
          @JsonKey(name: "update_user_name") final String? updateUserName}) =
      _$SoothsayingDetailImpl;

  factory _SoothsayingDetail.fromJson(Map<String, dynamic> json) =
      _$SoothsayingDetailImpl.fromJson;

  @override
  @JsonKey(name: "birthday")
  String get birthday;
  @override
  @JsonKey(name: "create_time")
  String? get createTime;
  @override
  @JsonKey(name: "create_user_id")
  int? get createUserId;
  @override
  @JsonKey(name: "create_user_name")
  String? get createUserName;
  @override
  @JsonKey(name: "gender")
  String get gender;
  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "update_time")
  String? get updateTime;
  @override
  @JsonKey(name: "update_user_id")
  int? get updateUserId;
  @override
  @JsonKey(name: "update_user_name")
  String? get updateUserName;

  /// Create a copy of SoothsayingDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SoothsayingDetailImplCopyWith<_$SoothsayingDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
