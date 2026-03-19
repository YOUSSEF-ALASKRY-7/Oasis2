import 'package:dio/dio.dart';

class Api_interceptors extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[''];
    super.onRequest(options, handler);
  }

}