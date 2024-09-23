// To parse this JSON data, do
//
//     final improveLuck = improveLuckFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';

part 'improve_luck.freezed.dart';
part 'improve_luck.g.dart';

///提运结果
@freezed
class ImproveLuck with _$ImproveLuck {
  const factory ImproveLuck({
    @JsonKey(name: "bazi") String? bazi,
    @JsonKey(name: "birthday") String? birthday,
    @JsonKey(name: "duiyingjingshi") String? duiyingjingshi,
    @JsonKey(name: "duiyingyanse") String? duiyingyanse,
    @JsonKey(name: "gender") String? gender,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "pinghengfangshi") String? pinghengfangshi,
    @JsonKey(name: "shiyongyuansu") String? shiyongyuansu,
    @JsonKey(name: "wuxingqianruo") String? wuxingqianruo,
    @JsonKey(name: "yunshifenxi") String? yunshifenxi,
    @JsonKey(name: "zishenwuxing") String? zishenwuxing,
  }) = _ImproveLuck;

  factory ImproveLuck.fromJson(Map<String, dynamic> json) => _$ImproveLuckFromJson(json);
}
