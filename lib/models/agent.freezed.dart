// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agent.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Agent _$AgentFromJson(Map<String, dynamic> json) {
  return _Agent.fromJson(json);
}

/// @nodoc
mixin _$Agent {
  @JsonKey(name: "account")
  String? get account => throw _privateConstructorUsedError;
  @JsonKey(name: "agentNumber")
  String? get agentNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "code")
  String? get code => throw _privateConstructorUsedError;
  @JsonKey(name: "id")
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "mallId")
  String? get mallId => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String? get name => throw _privateConstructorUsedError;

  /// Serializes this Agent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Agent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AgentCopyWith<Agent> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AgentCopyWith<$Res> {
  factory $AgentCopyWith(Agent value, $Res Function(Agent) then) =
      _$AgentCopyWithImpl<$Res, Agent>;
  @useResult
  $Res call(
      {@JsonKey(name: "account") String? account,
      @JsonKey(name: "agentNumber") String? agentNumber,
      @JsonKey(name: "code") String? code,
      @JsonKey(name: "id") String? id,
      @JsonKey(name: "mallId") String? mallId,
      @JsonKey(name: "name") String? name});
}

/// @nodoc
class _$AgentCopyWithImpl<$Res, $Val extends Agent>
    implements $AgentCopyWith<$Res> {
  _$AgentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Agent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? account = freezed,
    Object? agentNumber = freezed,
    Object? code = freezed,
    Object? id = freezed,
    Object? mallId = freezed,
    Object? name = freezed,
  }) {
    return _then(_value.copyWith(
      account: freezed == account
          ? _value.account
          : account // ignore: cast_nullable_to_non_nullable
              as String?,
      agentNumber: freezed == agentNumber
          ? _value.agentNumber
          : agentNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      mallId: freezed == mallId
          ? _value.mallId
          : mallId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AgentImplCopyWith<$Res> implements $AgentCopyWith<$Res> {
  factory _$$AgentImplCopyWith(
          _$AgentImpl value, $Res Function(_$AgentImpl) then) =
      __$$AgentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "account") String? account,
      @JsonKey(name: "agentNumber") String? agentNumber,
      @JsonKey(name: "code") String? code,
      @JsonKey(name: "id") String? id,
      @JsonKey(name: "mallId") String? mallId,
      @JsonKey(name: "name") String? name});
}

/// @nodoc
class __$$AgentImplCopyWithImpl<$Res>
    extends _$AgentCopyWithImpl<$Res, _$AgentImpl>
    implements _$$AgentImplCopyWith<$Res> {
  __$$AgentImplCopyWithImpl(
      _$AgentImpl _value, $Res Function(_$AgentImpl) _then)
      : super(_value, _then);

  /// Create a copy of Agent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? account = freezed,
    Object? agentNumber = freezed,
    Object? code = freezed,
    Object? id = freezed,
    Object? mallId = freezed,
    Object? name = freezed,
  }) {
    return _then(_$AgentImpl(
      account: freezed == account
          ? _value.account
          : account // ignore: cast_nullable_to_non_nullable
              as String?,
      agentNumber: freezed == agentNumber
          ? _value.agentNumber
          : agentNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      mallId: freezed == mallId
          ? _value.mallId
          : mallId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AgentImpl implements _Agent {
  const _$AgentImpl(
      {@JsonKey(name: "account") this.account,
      @JsonKey(name: "agentNumber") this.agentNumber,
      @JsonKey(name: "code") this.code,
      @JsonKey(name: "id") this.id,
      @JsonKey(name: "mallId") this.mallId,
      @JsonKey(name: "name") this.name});

  factory _$AgentImpl.fromJson(Map<String, dynamic> json) =>
      _$$AgentImplFromJson(json);

  @override
  @JsonKey(name: "account")
  final String? account;
  @override
  @JsonKey(name: "agentNumber")
  final String? agentNumber;
  @override
  @JsonKey(name: "code")
  final String? code;
  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "mallId")
  final String? mallId;
  @override
  @JsonKey(name: "name")
  final String? name;

  @override
  String toString() {
    return 'Agent(account: $account, agentNumber: $agentNumber, code: $code, id: $id, mallId: $mallId, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AgentImpl &&
            (identical(other.account, account) || other.account == account) &&
            (identical(other.agentNumber, agentNumber) ||
                other.agentNumber == agentNumber) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.mallId, mallId) || other.mallId == mallId) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, account, agentNumber, code, id, mallId, name);

  /// Create a copy of Agent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AgentImplCopyWith<_$AgentImpl> get copyWith =>
      __$$AgentImplCopyWithImpl<_$AgentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AgentImplToJson(
      this,
    );
  }
}

abstract class _Agent implements Agent {
  const factory _Agent(
      {@JsonKey(name: "account") final String? account,
      @JsonKey(name: "agentNumber") final String? agentNumber,
      @JsonKey(name: "code") final String? code,
      @JsonKey(name: "id") final String? id,
      @JsonKey(name: "mallId") final String? mallId,
      @JsonKey(name: "name") final String? name}) = _$AgentImpl;

  factory _Agent.fromJson(Map<String, dynamic> json) = _$AgentImpl.fromJson;

  @override
  @JsonKey(name: "account")
  String? get account;
  @override
  @JsonKey(name: "agentNumber")
  String? get agentNumber;
  @override
  @JsonKey(name: "code")
  String? get code;
  @override
  @JsonKey(name: "id")
  String? get id;
  @override
  @JsonKey(name: "mallId")
  String? get mallId;
  @override
  @JsonKey(name: "name")
  String? get name;

  /// Create a copy of Agent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AgentImplCopyWith<_$AgentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
