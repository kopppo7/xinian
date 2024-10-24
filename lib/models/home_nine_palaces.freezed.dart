// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_nine_palaces.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HomeNinePalaces _$HomeNinePalacesFromJson(Map<String, dynamic> json) {
  return _HomeNinePalaces.fromJson(json);
}

/// @nodoc
mixin _$HomeNinePalaces {
  @JsonKey(name: "content")
  String? get content => throw _privateConstructorUsedError;
  @JsonKey(name: "id")
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: "title")
  String? get title => throw _privateConstructorUsedError;

  /// Serializes this HomeNinePalaces to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HomeNinePalaces
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeNinePalacesCopyWith<HomeNinePalaces> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeNinePalacesCopyWith<$Res> {
  factory $HomeNinePalacesCopyWith(
          HomeNinePalaces value, $Res Function(HomeNinePalaces) then) =
      _$HomeNinePalacesCopyWithImpl<$Res, HomeNinePalaces>;
  @useResult
  $Res call(
      {@JsonKey(name: "content") String? content,
      @JsonKey(name: "id") String? id,
      @JsonKey(name: "title") String? title});
}

/// @nodoc
class _$HomeNinePalacesCopyWithImpl<$Res, $Val extends HomeNinePalaces>
    implements $HomeNinePalacesCopyWith<$Res> {
  _$HomeNinePalacesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeNinePalaces
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = freezed,
    Object? id = freezed,
    Object? title = freezed,
  }) {
    return _then(_value.copyWith(
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HomeNinePalacesImplCopyWith<$Res>
    implements $HomeNinePalacesCopyWith<$Res> {
  factory _$$HomeNinePalacesImplCopyWith(_$HomeNinePalacesImpl value,
          $Res Function(_$HomeNinePalacesImpl) then) =
      __$$HomeNinePalacesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "content") String? content,
      @JsonKey(name: "id") String? id,
      @JsonKey(name: "title") String? title});
}

/// @nodoc
class __$$HomeNinePalacesImplCopyWithImpl<$Res>
    extends _$HomeNinePalacesCopyWithImpl<$Res, _$HomeNinePalacesImpl>
    implements _$$HomeNinePalacesImplCopyWith<$Res> {
  __$$HomeNinePalacesImplCopyWithImpl(
      _$HomeNinePalacesImpl _value, $Res Function(_$HomeNinePalacesImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeNinePalaces
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = freezed,
    Object? id = freezed,
    Object? title = freezed,
  }) {
    return _then(_$HomeNinePalacesImpl(
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HomeNinePalacesImpl implements _HomeNinePalaces {
  const _$HomeNinePalacesImpl(
      {@JsonKey(name: "content") this.content,
      @JsonKey(name: "id") this.id,
      @JsonKey(name: "title") this.title});

  factory _$HomeNinePalacesImpl.fromJson(Map<String, dynamic> json) =>
      _$$HomeNinePalacesImplFromJson(json);

  @override
  @JsonKey(name: "content")
  final String? content;
  @override
  @JsonKey(name: "id")
  final String? id;
  @override
  @JsonKey(name: "title")
  final String? title;

  @override
  String toString() {
    return 'HomeNinePalaces(content: $content, id: $id, title: $title)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeNinePalacesImpl &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, content, id, title);

  /// Create a copy of HomeNinePalaces
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeNinePalacesImplCopyWith<_$HomeNinePalacesImpl> get copyWith =>
      __$$HomeNinePalacesImplCopyWithImpl<_$HomeNinePalacesImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HomeNinePalacesImplToJson(
      this,
    );
  }
}

abstract class _HomeNinePalaces implements HomeNinePalaces {
  const factory _HomeNinePalaces(
      {@JsonKey(name: "content") final String? content,
      @JsonKey(name: "id") final String? id,
      @JsonKey(name: "title") final String? title}) = _$HomeNinePalacesImpl;

  factory _HomeNinePalaces.fromJson(Map<String, dynamic> json) =
      _$HomeNinePalacesImpl.fromJson;

  @override
  @JsonKey(name: "content")
  String? get content;
  @override
  @JsonKey(name: "id")
  String? get id;
  @override
  @JsonKey(name: "title")
  String? get title;

  /// Create a copy of HomeNinePalaces
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeNinePalacesImplCopyWith<_$HomeNinePalacesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
