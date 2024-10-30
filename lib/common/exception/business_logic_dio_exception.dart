import 'package:dio/dio.dart';

class BusinessLogicDioException extends DioException {
  BusinessLogicDioException({
    required super.requestOptions,
    super.response,
    super.type = DioExceptionType.unknown,
    super.error,
    StackTrace? stackTrace,
    super.message,
  });

  factory BusinessLogicDioException.formDioException({
    required DioException error,
  }) =>
      BusinessLogicDioException(
        type: error.type,
        requestOptions: error.requestOptions,
        response: error.response,
        error: error.error,
        stackTrace: error.stackTrace,
        message: error.message,
      );
}
