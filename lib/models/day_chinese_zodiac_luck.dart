// To parse this JSON data, do
//
//     final dayChineseZodiacLuck = dayChineseZodiacLuckFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'day_chinese_zodiac_luck.freezed.dart';
part 'day_chinese_zodiac_luck.g.dart';

DayChineseZodiacLuck dayChineseZodiacLuckFromJson(String str) => DayChineseZodiacLuck.fromJson(json.decode(str));

String dayChineseZodiacLuckToJson(DayChineseZodiacLuck data) => json.encode(data.toJson());

///日柱生肖运势
@freezed
class DayChineseZodiacLuck with _$DayChineseZodiacLuck {
  const factory DayChineseZodiacLuck({
    @JsonKey(name: "birthday") String? birthday,
    @JsonKey(name: "caiyunContent") String? caiyunContent,
    @JsonKey(name: "content") String? content,
    @JsonKey(name: "ganqingContent") String? ganqingContent,
    @JsonKey(name: "gender") int? gender,
    @JsonKey(name: "jiankangContent") String? jiankangContent,
    @JsonKey(name: "liuyueContent") String? liuyueContent,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "shengxiao") String? shengxiao,
    @JsonKey(name: "shiyeContent") String? shiyeContent,
  }) = _DayChineseZodiacLuck;

  factory DayChineseZodiacLuck.fromJson(Map<String, dynamic> json) => _$DayChineseZodiacLuckFromJson(json);
}
