// To parse this JSON data, do
//
//     final improveLuck = improveLuckFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'improve_luck.freezed.dart';
part 'improve_luck.g.dart';

ImproveLuck improveLuckFromJson(String str) => ImproveLuck.fromJson(json.decode(str));

String improveLuckToJson(ImproveLuck data) => json.encode(data.toJson());

///提运结果
@freezed
class ImproveLuck with _$ImproveLuck {
  const factory ImproveLuck({
    required String bazi,
    required String birthday,
    required String duiyingjingshi,
    required String duiyingyanse,
    required int gender,
    required String name,
    required String pinghengfangshi,
    required String shiyongyuansu,
    required String tiyunjingshi,
    required String wuxingqianruo,
    required String yunshifenxi,
    required String zishenwuxing,
  }) = _ImproveLuck;

  factory ImproveLuck.fromJson(Map<String, dynamic> json) => _$ImproveLuckFromJson(json);
}
