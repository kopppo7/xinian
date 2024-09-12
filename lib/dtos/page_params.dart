// To parse this JSON data, do
//
//     final pageParams = pageParamsFromJson(jsonString);

import 'package:designer/dtos/page.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'page_params.freezed.dart';
part 'page_params.g.dart';

PageParams pageParamsFromJson(String str) => PageParams.fromJson(json.decode(str));

String pageParamsToJson(PageParams data) => json.encode(data.toJson());

///ApifoxModel
@freezed
class PageParams with _$PageParams {
  const factory PageParams({
    @JsonKey(name: "data") Map<String, dynamic>? data,
    @JsonKey(name: "page") required Page page,
  }) = _PageParams;

  factory PageParams.fromJson(Map<String, dynamic> json) => _$PageParamsFromJson(json);
}
