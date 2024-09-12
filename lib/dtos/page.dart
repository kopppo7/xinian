// To parse this JSON data, do
//
//     final page = pageFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'page.freezed.dart';
part 'page.g.dart';

Page pageFromJson(String str) => Page.fromJson(json.decode(str));

String pageToJson(Page data) => json.encode(data.toJson());

///Page
@freezed
class Page with _$Page {
  const factory Page({
    @JsonKey(name: "current") int? current,
    @JsonKey(name: "records") Map<String, dynamic>? records,
    @JsonKey(name: "size") int? size,
    @JsonKey(name: "total") int? total,
  }) = _Page;

  factory Page.fromJson(Map<String, dynamic> json) => _$PageFromJson(json);
}
