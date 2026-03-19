import 'package:dio/dio.dart';
import 'package:oisis2/core/api/api_consumer.dart';
import 'package:oisis2/core/api/dio_interceptors.dart';
import 'package:oisis2/core/errors/Exceptions.dart';
import 'package:oisis2/core/errors/error_model.dart';

class dioconsumer extends api_consumer{
  final Dio dio;

  dioconsumer(this.dio){
    dio.options.baseUrl='https://dummyjson.com/';
    dio.interceptors.add(Api_interceptors());//send headers
    dio.interceptors.add(LogInterceptor(
      request: true,requestHeader: true,requestBody: true,responseBody: true,responseHeader: true,error: true,
    ));//بيراقب الريكوست والرسيبونس ويطبعهم قي الكونسول
  }
  @override
  Future<dynamic> delete(String path, {Object? data, Map<String, dynamic>? QueryParametars}) async {
    try {
      final response = await dio.delete(path,data: data,queryParameters:QueryParametars );
      return response.data;
    } on DioException catch (e) {
     handlExceptions(e);
     }
    }

  @override
  Future<dynamic> get(String path, {Object? data, Map<String, dynamic>? QueryParametars}) {
    // TODO: implement get
    throw UnimplementedError();
  }

  @override
  Future<dynamic> patch(String path, {Object? data, Map<String, dynamic>? QueryParametars}) {
    // TODO: implement patch
    throw UnimplementedError();
  }

  @override
  Future<dynamic> post(String path, {Object? data, Map<String, dynamic>? QueryParametars}) {
    // TODO: implement post
    throw UnimplementedError();
  }
  }
