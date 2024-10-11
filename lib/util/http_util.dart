import 'package:designer/common/app_const.dart';
import 'package:designer/dtos/response_wrapper.dart';
import 'package:designer/env/env.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:dio/dio.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/route_manager.dart';
import 'package:logger/logger.dart';

class HttpUtil {
  static late Dio _dio;

  /// 通用全局单例，第一次使用时初始化。
  HttpUtil._internal() {
    _dio = Dio(BaseOptions(
      baseUrl: Env.envConfig.baseUrl,
      // contentType: ,
      // responseType: ,
      headers: {'Content-Type': 'application/json'},
      connectTimeout: const Duration(milliseconds: AppConst.connectTimeout),
      receiveTimeout: const Duration(milliseconds: AppConst.receiveTimeout),
      sendTimeout: const Duration(milliseconds: AppConst.sendTimeout),
      extra: {'cancelDuplicatedRequest': true}, // 是否取消重复请求
    ));
    _init();
  }

  /// 获取单例本身
  static final HttpUtil _instance = HttpUtil._internal();

  static HttpUtil getInstance() => _instance;

  /// 初始化 dio
  void _init() {
    // 添加拦截器
    _dio.interceptors.add(LoadingInterceptor());
    _dio.interceptors.add(VerificationResultInterceptor());
    _dio.interceptors.add(LogInterceptor());
  }

  /// request
  Future request(String url, {Object? data, Map<String, dynamic>? queryParameters, Options? options, CancelToken? requestToken}) async {
    try {
      Response response = await _dio.request(url, data: data, queryParameters: queryParameters, options: options, cancelToken: requestToken);
      return response.data;
    } on BusinessLogicDioException catch (e) {
      _handleBusinessLogicExceptions(e);
    } on DioException catch (e) {
      _handleExceptions(e);
    }
    return null;
  }

  /// get 请求
  Future get(String url, {Map<String, dynamic>? params, Options? options, CancelToken? requestToken}) async {
    try {
      Response response = await _dio.get(url, queryParameters: params, options: options, cancelToken: requestToken);
      ResponseWrapper responseWrapper = ResponseWrapper.fromJson(response.data);
      return responseWrapper.data;
    } on BusinessLogicDioException catch (e) {
      _handleBusinessLogicExceptions(e);
    } on DioException catch (e) {
      _handleExceptions(e);
    }
  }

  /// post 请求
  Future post(String url, {Object? data, Map<String, dynamic>? queryParameters, Options? options, CancelToken? requestToken}) async {
    try {
      Response response = await _dio.post(url, data: data, queryParameters: queryParameters, options: options, cancelToken: requestToken);
      ResponseWrapper responseWrapper = ResponseWrapper.fromJson(response.data);
      return responseWrapper.data;
    } on BusinessLogicDioException catch (e) {
      _handleBusinessLogicExceptions(e);
    } on DioException catch (e) {
      _handleExceptions(e);
    }
  }

  /// put 请求
  Future put(String url, {Map<String, dynamic>? data, Options? options, CancelToken? requestToken}) async {
    try {
      Response response = await _dio.put(url, data: data, options: options, cancelToken: requestToken);
      ResponseWrapper responseWrapper = ResponseWrapper.fromJson(response.data);
      return responseWrapper.data;
    } on BusinessLogicDioException catch (e) {
      _handleBusinessLogicExceptions(e);
    } on DioException catch (e) {
      _handleExceptions(e);
    }
  }

  /// patch 请求
  Future patch(String url, {Map<String, dynamic>? data, Options? options, CancelToken? requestToken}) async {
    try {
      Response response = await _dio.patch(url, data: data, options: options, cancelToken: requestToken);
      ResponseWrapper responseWrapper = ResponseWrapper.fromJson(response.data);
      return responseWrapper.data;
    } on BusinessLogicDioException catch (e) {
      _handleBusinessLogicExceptions(e);
    } on DioException catch (e) {
      _handleExceptions(e);
    }
  }

  /// delete 请求
  Future delete(String url, {Map<String, dynamic>? data, Options? options, CancelToken? requestToken}) async {
    try {
      Response response = await _dio.delete(url, data: data, options: options, cancelToken: requestToken);
      ResponseWrapper responseWrapper = ResponseWrapper.fromJson(response.data);
      return responseWrapper.data;
    } on BusinessLogicDioException catch (e) {
      _handleBusinessLogicExceptions(e);
    } on DioException catch (e) {
      _handleExceptions(e);
    }
  }

  /// 下载文件
  Future downloadFile(urlPath, savePath, {Options? options, CancelToken? requestToken, ProgressCallback? onReceiveProgress}) async {
    try {
      Response response = await _dio.download(urlPath, savePath, onReceiveProgress: onReceiveProgress, options: options, cancelToken: requestToken);
      return response.data;
    } on BusinessLogicDioException catch (e) {
      _handleBusinessLogicExceptions(e);
    } on DioException catch (e) {
      _handleExceptions(e);
    }
  }

  /// 设置当前 token
  void setAuthToken(String? token) {
    if (null == token) {
      _dio.options.headers.remove('authorization');
    } else {
      _dio.options.headers['authorization'] = token;
    }
  }

  void _handleBusinessLogicExceptions(DioException e) {
    _handleExceptions(e);
  }

  void _handleExceptions(DioException e) {
    if (e.message == "Bad credentials") {
      EasyLoading.showToast("账号或密码错误"); // 先写死，后期再改
    } else {
      EasyLoading.showToast(e.message!);
    }
  }
}

class VerificationResultInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (response.statusCode == 200 &&
        (response.requestOptions.path.contains('/oauth/token') || response.requestOptions.path.contains('testapi.xinian727.cn'))) {
      super.onResponse(response, handler);
    } else {
      ResponseWrapper responseWrapper = ResponseWrapper.fromJson(response.data);
      if (!responseWrapper.flag) {
        BusinessLogicDioException error = BusinessLogicDioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.unknown,
          message: responseWrapper.message,
        );
        handler.reject(error);
      } else {
        super.onResponse(response, handler);
      }
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 424) {
      // 登录失败处理
      Get.offAllNamed(Routes.login);
      handler.resolve(err.response!);
    } else if (err.response?.statusCode == 426) {
      BusinessLogicDioException error = BusinessLogicDioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: DioExceptionType.unknown,
        message: err.response?.data['title'],
      );
      super.onError(BusinessLogicDioException.formDioException(error: error), handler);
    } else {
      super.onError(err, handler);
    }
  }
}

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

class LoadingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    EasyLoading.show(status: AppConst.loadingText);
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    EasyLoading.dismiss();
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    EasyLoading.dismiss();
    super.onError(err, handler);
  }
}

class LogInterceptor extends Interceptor {
  Logger logger = Logger(
      printer: PrettyPrinter(
    methodCount: 0,
  ));

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    StringBuffer buffer = StringBuffer();
    buffer.writeln("请求url：${options.path}");
    buffer.writeln("请求头：${options.headers}");
    buffer.writeln("请求方法：${options.method}");
    buffer.writeln("请求QueryParameters：${options.queryParameters}");
    buffer.write("请求参数：${options.data}");
    logger.d(buffer.toString());
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.d("响应结果：${response.data}");
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.e("请求错误：${err.message}");
    super.onError(err, handler);
  }
}
