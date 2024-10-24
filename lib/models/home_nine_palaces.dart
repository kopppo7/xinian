// To parse this JSON data, do
//
//     final homeNinePalaces = homeNinePalacesFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'home_nine_palaces.freezed.dart';
part 'home_nine_palaces.g.dart';

HomeNinePalaces homeNinePalacesFromJson(String str) => HomeNinePalaces.fromJson(json.decode(str));

String homeNinePalacesToJson(HomeNinePalaces data) => json.encode(data.toJson());

///居家九宫
@freezed
class HomeNinePalaces with _$HomeNinePalaces {
  const factory HomeNinePalaces({
    @JsonKey(name: "content") String? content,
    @JsonKey(name: "id") String? id,
    @JsonKey(name: "title") String? title,
  }) = _HomeNinePalaces;

  factory HomeNinePalaces.fromJson(Map<String, dynamic> json) => _$HomeNinePalacesFromJson(json);
}
