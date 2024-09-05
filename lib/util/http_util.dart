import 'package:designer/common/app_const.dart';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class HttpUtil {
  static late Dio dio;

  /// 通用全局单例，第一次使用时初始化。
  HttpUtil._internal() {
    dio = Dio(BaseOptions(
      baseUrl: AppConst.baseUrl,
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
    dio.interceptors.add(LogInterceptor());
  }

  /// get 请求
  Future get(String url, {Map<String, dynamic>? params, Options? options, CancelToken? requestToken}) async {
    Response response = {} as Response;
    response = await dio.get(url, queryParameters: params, options: options, cancelToken: requestToken);
    return response.data;
  }

  /// post 请求
  Future post(String url, {Map<String, dynamic>? data, Options? options, CancelToken? requestToken}) async {
    Response response;
    response = await dio.post(url, data: data, options: options, cancelToken: requestToken);
    return response.data;
  }

  /// put 请求
  Future put(String url, {Map<String, dynamic>? data, Options? options, CancelToken? requestToken}) async {
    // 可转为使用 request 代替，简化代码。
    Response response = {} as Response;
    response = await dio.put(url, data: data, options: options, cancelToken: requestToken);
    return response.data;
  }

  /// patch 请求
  Future patch(String url, {Map<String, dynamic>? data, Options? options, CancelToken? requestToken}) async {
    Response response = {} as Response;
    response = await dio.patch(url, data: data, options: options, cancelToken: requestToken);
    return response.data;
  }

  /// delete 请求
  Future delete(String url, {Map<String, dynamic>? data, Options? options, CancelToken? requestToken}) async {
    Response response = {} as Response;
    response = await dio.delete(url, data: data, options: options, cancelToken: requestToken);
    return response.data;
  }

  /// 下载文件
  Future downloadFile(urlPath, savePath, {Options? options, CancelToken? requestToken}) async {
    Response response = {} as Response;
    response = await dio.download(urlPath, savePath, onReceiveProgress: (int count, int total) {
      // 进度
      print("$count $total");
    }, options: options, cancelToken: requestToken);
    return response.data;
  }

  /// 设置当前 token
  static HttpUtil setAuthToken(String? token) {
    if (null == token) {
      dio.options.headers.remove('authorization');
    } else {
      dio.options.headers['authorization'] = token;
    }
    return _instance;
  }
}

class LogInterceptor extends Interceptor {
  Logger logger = Logger(
      printer: PrettyPrinter(
    methodCount: 0,
  ));

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    logger.d("请求url：${options.path}");
    logger.d("请求QueryParameters：${options.queryParameters}");
    logger.d("请求头：${options.headers}");
    logger.d("请求方法：${options.method}");
    logger.d("请求参数：${options.data}");
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.d("响应结果：${response.data}");
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.d("请求错误：${err.message}");
    super.onError(err, handler);
  }
}
