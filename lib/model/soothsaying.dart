// To parse this JSON data, do
//
//     final soothsaying = soothsayingFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'soothsaying.freezed.dart';
part 'soothsaying.g.dart';

Soothsaying soothsayingFromJson(String str) => Soothsaying.fromJson(json.decode(str));

String soothsayingToJson(Soothsaying data) => json.encode(data.toJson());

@freezed
class Soothsaying with _$Soothsaying {
  const factory Soothsaying({
    String? name,
    String? gender,
    String? birthday,
    String? lunarCalendar,
    String? eightCharacters,
    String? fiveElements,
    Wuxingliliang? wuxingliliang,
    Riganrenge? riganrenge,
    Riganlunming? riganlunming,
    Zonghemingpan? zonghemingpan,
  }) = _Soothsaying;

  factory Soothsaying.fromJson(Map<String, dynamic> json) => _$SoothsayingFromJson(json);
}

@freezed
class Riganlunming with _$Riganlunming {
  const factory Riganlunming({
    String? xinggejiexi,
    String? aiqingjiexi,
    String? shiyejiexi,
    String? caiyunjiexi,
    String? jiankangjiexi,
  }) = _Riganlunming;

  factory Riganlunming.fromJson(Map<String, dynamic> json) => _$RiganlunmingFromJson(json);
}

@freezed
class Riganrenge with _$Riganrenge {
  const factory Riganrenge({
    String? riganfenxi,
    String? riganrenge,
    String? ming,
    String? mingjieguo,
  }) = _Riganrenge;

  factory Riganrenge.fromJson(Map<String, dynamic> json) => _$RiganrengeFromJson(json);
}

@freezed
class Wuxingliliang with _$Wuxingliliang {
  const factory Wuxingliliang({
    String? rizhuwuxing,
    String? shanyongshencankao,
    String? jielun,
  }) = _Wuxingliliang;

  factory Wuxingliliang.fromJson(Map<String, dynamic> json) => _$WuxingliliangFromJson(json);
}

@freezed
class Zonghemingpan with _$Zonghemingpan {
  const factory Zonghemingpan({
    String? wuxingzhixing,
    String? yicongshihangye,
    Yuerishimingli? yuerishimingli,
    String? shengxiaogexing,
    String? yunshi,
  }) = _Zonghemingpan;

  factory Zonghemingpan.fromJson(Map<String, dynamic> json) => _$ZonghemingpanFromJson(json);
}

@freezed
class Yuerishimingli with _$Yuerishimingli {
  const factory Yuerishimingli({
    String? yue,
    String? ri,
    String? shi,
  }) = _Yuerishimingli;

  factory Yuerishimingli.fromJson(Map<String, dynamic> json) => _$YuerishimingliFromJson(json);
}
