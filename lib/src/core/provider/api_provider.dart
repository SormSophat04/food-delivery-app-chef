import 'package:dio/dio.dart';
import 'package:food_delivery_app_chef/src/core/services/api_endpoint.dart';

class ApiProvider {
  final Dio dio;

  ApiProvider() : dio = _createDio();

  static Dio _createDio() {
    var timeout = const Duration(milliseconds: 30000);
    var dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoint.baseUrl,
        connectTimeout: timeout,
        receiveTimeout: timeout,
        sendTimeout: timeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    return dio;
  }

  Future<Response> get(
    String url, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return await dio.get(url, queryParameters: queryParameters);
  }

  Future<Response> post(
    String url, {
    body,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await dio.post(
      url,
      queryParameters: queryParameters,
      data: body,
      options: options,
    );
  }

  Future<Response> patch(
    String url, {
    body,
    Map<String, dynamic>? queryParameters,
  }) async {
    return await dio.patch(url, queryParameters: queryParameters, data: body);
  }

  Future<Response> put(
    String url, {
    body,
    Map<String, dynamic>? queryParameters,
  }) async {
    return await dio.put(url, queryParameters: queryParameters, data: body);
  }

  Future<Response> delete(
    String url, {
    body,
    Map<String, dynamic>? queryParameters,
  }) async {
    return await dio.delete(url, queryParameters: queryParameters, data: body);
  }
}
