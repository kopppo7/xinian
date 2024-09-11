// To parse this JSON data, do
//
//     final loginResult = loginResultFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'login_result.freezed.dart';
part 'login_result.g.dart';

LoginResult loginResultFromJson(String str) => LoginResult.fromJson(json.decode(str));

String loginResultToJson(LoginResult data) => json.encode(data.toJson());

@freezed
class LoginResult with _$LoginResult {
  const factory LoginResult({
    @JsonKey(name: "access_token") required String accessToken,
    @JsonKey(name: "active") required bool active,
    @JsonKey(name: "client_id") required String clientId,
    @JsonKey(name: "expires_in") required int expiresIn,
    @JsonKey(name: "license") required String license,
    @JsonKey(name: "refresh_token") required String refreshToken,
    @JsonKey(name: "scope") required String scope,
    @JsonKey(name: "token_type") required String tokenType,
    @JsonKey(name: "user_id") required String userId,
    @JsonKey(name: "username") required String username,
  }) = _LoginResult;

  factory LoginResult.fromJson(Map<String, dynamic> json) => _$LoginResultFromJson(json);
}
