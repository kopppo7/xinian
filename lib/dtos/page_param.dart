// To parse this JSON data, do
//
//     final pageParam = pageParamFromJson(jsonString);

import 'package:designer/dtos/page.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'page_param.freezed.dart';
part 'page_param.g.dart';

PageParam pageParamFromJson(String str) => PageParam.fromJson(json.decode(str));

String pageParamToJson(PageParam data) => json.encode(data.toJson());

///PageParam
@freezed
class PageParam with _$PageParam {
  const factory PageParam({
    @JsonKey(name: "data") required Map<String, dynamic> data,
    @JsonKey(name: "page") required Page page,
  }) = _PageParam;

  factory PageParam.fromJson(Map<String, dynamic> json) => _$PageParamFromJson(json);

  factory PageParam.normal({int current = 1, int size = 10, Map<String, dynamic>? data}) => PageParam(page: Page(current: current, size: size),  data: data ?? {});
}
