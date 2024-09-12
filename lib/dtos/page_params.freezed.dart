// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'page_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PageParams _$PageParamsFromJson(Map<String, dynamic> json) {
  return _PageParams.fromJson(json);
}

/// @nodoc
mixin _$PageParams {
  @JsonKey(name: "data")
  Map<String, dynamic>? get data => throw _privateConstructorUsedError;
  @JsonKey(name: "page")
  Page get page => throw _privateConstructorUsedError;

  /// Serializes this PageParams to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PageParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PageParamsCopyWith<PageParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PageParamsCopyWith<$Res> {
  factory $PageParamsCopyWith(
          PageParams value, $Res Function(PageParams) then) =
      _$PageParamsCopyWithImpl<$Res, PageParams>;
  @useResult
  $Res call(
      {@JsonKey(name: "data") Map<String, dynamic>? data,
      @JsonKey(name: "page") Page page});

  $PageCopyWith<$Res> get page;
}

/// @nodoc
class _$PageParamsCopyWithImpl<$Res, $Val extends PageParams>
    implements $PageParamsCopyWith<$Res> {
  _$PageParamsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PageParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? page = null,
  }) {
    return _then(_value.copyWith(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as Page,
    ) as $Val);
  }

  /// Create a copy of PageParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PageCopyWith<$Res> get page {
    return $PageCopyWith<$Res>(_value.page, (value) {
      return _then(_value.copyWith(page: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PageParamsImplCopyWith<$Res>
    implements $PageParamsCopyWith<$Res> {
  factory _$$PageParamsImplCopyWith(
          _$PageParamsImpl value, $Res Function(_$PageParamsImpl) then) =
      __$$PageParamsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "data") Map<String, dynamic>? data,
      @JsonKey(name: "page") Page page});

  @override
  $PageCopyWith<$Res> get page;
}

/// @nodoc
class __$$PageParamsImplCopyWithImpl<$Res>
    extends _$PageParamsCopyWithImpl<$Res, _$PageParamsImpl>
    implements _$$PageParamsImplCopyWith<$Res> {
  __$$PageParamsImplCopyWithImpl(
      _$PageParamsImpl _value, $Res Function(_$PageParamsImpl) _then)
      : super(_value, _then);

  /// Create a copy of PageParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
    Object? page = null,
  }) {
    return _then(_$PageParamsImpl(
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as Page,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PageParamsImpl implements _PageParams {
  const _$PageParamsImpl(
      {@JsonKey(name: "data") final Map<String, dynamic>? data,
      @JsonKey(name: "page") required this.page})
      : _data = data;

  factory _$PageParamsImpl.fromJson(Map<String, dynamic> json) =>
      _$$PageParamsImplFromJson(json);

  final Map<String, dynamic>? _data;
  @override
  @JsonKey(name: "data")
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey(name: "page")
  final Page page;

  @override
  String toString() {
    return 'PageParams(data: $data, page: $page)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PageParamsImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.page, page) || other.page == page));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), page);

  /// Create a copy of PageParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PageParamsImplCopyWith<_$PageParamsImpl> get copyWith =>
      __$$PageParamsImplCopyWithImpl<_$PageParamsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PageParamsImplToJson(
      this,
    );
  }
}

abstract class _PageParams implements PageParams {
  const factory _PageParams(
      {@JsonKey(name: "data") final Map<String, dynamic>? data,
      @JsonKey(name: "page") required final Page page}) = _$PageParamsImpl;

  factory _PageParams.fromJson(Map<String, dynamic> json) =
      _$PageParamsImpl.fromJson;

  @override
  @JsonKey(name: "data")
  Map<String, dynamic>? get data;
  @override
  @JsonKey(name: "page")
  Page get page;

  /// Create a copy of PageParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PageParamsImplCopyWith<_$PageParamsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
