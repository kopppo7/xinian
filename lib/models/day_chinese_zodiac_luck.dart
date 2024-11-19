// To parse this JSON data, do
//
//     final dayChineseZodiacLuck = dayChineseZodiacLuckFromMap(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'day_chinese_zodiac_luck.freezed.dart';
part 'day_chinese_zodiac_luck.g.dart';

DayChineseZodiacLuck dayChineseZodiacLuckFromJson(String str) => DayChineseZodiacLuck.fromJson(json.decode(str));

String dayChineseZodiacLuckToJson(DayChineseZodiacLuck data) => json.encode(data.toJson());

///日柱生肖运程
@freezed
class DayChineseZodiacLuck with _$DayChineseZodiacLuck {
  const factory DayChineseZodiacLuck({
    @JsonKey(name: "birthday") String? birthday,
    @JsonKey(name: "content") String? content,
    @JsonKey(name: "dataList") List<DataList>? dataList,
    @JsonKey(name: "gender") int? gender,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "shengxiao") String? shengxiao,
  }) = _DayChineseZodiacLuck;

  factory DayChineseZodiacLuck.fromJson(Map<String, dynamic> json) => _$DayChineseZodiacLuckFromJson(json);
}

@freezed
class DataList with _$DataList {
  const factory DataList({
    @JsonKey(name: "introduce") String? introduce,
    @JsonKey(name: "title") String? title,
  }) = _DataList;

  factory DataList.fromJson(Map<String, dynamic> json) => _$DataListFromJson(json);
}
