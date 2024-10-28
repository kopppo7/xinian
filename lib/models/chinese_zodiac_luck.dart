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
    @JsonKey(name: "caiyunContent") String? caiyunContent,
    @JsonKey(name: "caiyunTitle") String? caiyunTitle,
    @JsonKey(name: "content") String? content,
    @JsonKey(name: "ganqingContent") String? ganqingContent,
    @JsonKey(name: "ganqingTitle") String? ganqingTitle,
    @JsonKey(name: "gender") int? gender,
    @JsonKey(name: "jiankangContent") String? jiankangContent,
    @JsonKey(name: "jiankangTitle") String? jiankangTitle,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "shengxiao") String? shengxiao,
    @JsonKey(name: "shiyeContent") String? shiyeContent,
    @JsonKey(name: "shiyeTitle") String? shiyeTitle,
    @JsonKey(name: "xueyeContent") String? xueyeContent,
    @JsonKey(name: "xueyeTitle") String? xueyeTitle,
    @JsonKey(name: "yunshizhanwangContent") String? yunshizhanwangContent,
    @JsonKey(name: "yunshizhanwangTitle") String? yunshizhanwangTitle,
  }) = _ChineseZodiacLuck;

  factory ChineseZodiacLuck.fromJson(Map<String, dynamic> json) => _$ChineseZodiacLuckFromJson(json);
}
