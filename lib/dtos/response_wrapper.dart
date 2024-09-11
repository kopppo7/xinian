// To parse this JSON data, do
//
//     final responseWrapper = responseWrapperFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'response_wrapper.freezed.dart';
part 'response_wrapper.g.dart';

ResponseWrapper responseWrapperFromJson(String str) => ResponseWrapper.fromJson(json.decode(str));

String responseWrapperToJson(ResponseWrapper data) => json.encode(data.toJson());

///ApifoxModel
@freezed
class ResponseWrapper with _$ResponseWrapper {
  const factory ResponseWrapper({
    int? code,
    Map<String, dynamic>? data,
    required bool flag,
    String? message,
    String? title,
  }) = _ResponseWrapper;

  factory ResponseWrapper.fromJson(Map<String, dynamic> json) => _$ResponseWrapperFromJson(json);
}
