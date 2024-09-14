// To parse this JSON data, do
//
//     final page = pageFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'page.freezed.dart';
part 'page.g.dart';

Page pageFromJson(String str) => Page.fromJson(json.decode(str));

String pageToJson(Page data) => json.encode(data.toJson());

///ApifoxModel
@freezed
class Page with _$Page {
  const factory Page({
    @JsonKey(name: "current") required int current,
    @JsonKey(name: "optimizeCountSql") bool? optimizeCountSql,
    @JsonKey(name: "orders") List<Order>? orders,
    @JsonKey(name: "pages") required int pages,
    @JsonKey(name: "records") required List<dynamic> records,
    @JsonKey(name: "searchCount") bool? searchCount,
    @JsonKey(name: "size") required int size,
    @JsonKey(name: "total") required int total,
  }) = _Page;

  factory Page.fromJson(Map<String, dynamic> json) => _$PageFromJson(json);
}

@freezed
class Order with _$Order {
  const factory Order({
    @JsonKey(name: "asc") bool? asc,
    @JsonKey(name: "column") String? column,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}
