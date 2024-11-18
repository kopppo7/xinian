// To parse this JSON data, do
//
//     final chineseZodiacLuck = chineseZodiacLuckFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'chinese_zodiac_luck.freezed.dart';
part 'chinese_zodiac_luck.g.dart';

ChineseZodiacLuck chineseZodiacLuckFromJson(String str) => ChineseZodiacLuck.fromJson(json.decode(str));

String chineseZodiacLuckToJson(ChineseZodiacLuck data) => json.encode(data.toJson());

///生肖运势
@freezed
class ChineseZodiacLuck with _$ChineseZodiacLuck {
  const factory ChineseZodiacLuck({
    @JsonKey(name: "birthday") String? birthday,
    @JsonKey(name: "content") String? content,
    @JsonKey(name: "dataList") List<DataList>? dataList,
    @JsonKey(name: "gender") int? gender,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "shengxiao") String? shengxiao,
  }) = _ChineseZodiacLuck;

  factory ChineseZodiacLuck.fromJson(Map<String, dynamic> json) => _$ChineseZodiacLuckFromJson(json);
}

@freezed
class DataList with _$DataList {
  const factory DataList({
    @JsonKey(name: "introduce") String? introduce,
    @JsonKey(name: "title") String? title,
  }) = _DataList;

  factory DataList.fromJson(Map<String, dynamic> json) => _$DataListFromJson(json);
}
