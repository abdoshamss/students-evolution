import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioConsumer {
  final Dio client;

  DioConsumer({required this.client}) {
    client.options.baseUrl =
        'https://api.students-evolution.com/v1/'; // Placeholder
    client.options.responseType = ResponseType.plain;
    client.options.followRedirects = false;

    if (kDebugMode) {
      client.interceptors.add(
        LogInterceptor(
          responseBody: true,
          error: true,
          requestHeader: true,
          responseHeader: false,
          request: true,
          requestBody: true,
        ),
      );
    }
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await client.get(path, queryParameters: queryParameters);
      return response;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  Future<Response> post(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await client.post(
        path,
        data: body,
        queryParameters: queryParameters,
      );
      return response;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  void _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw 'Connection timeout';
      case DioExceptionType.badResponse:
        switch (error.response?.statusCode) {
          case 400:
            throw 'Bad request';
          case 401:
            throw 'Unauthorized';
          case 404:
            throw 'Not found';
          case 500:
            throw 'Internal server error';
          default:
            throw 'Unexpected error';
        }
      case DioExceptionType.cancel:
        throw 'Request cancelled';
      case DioExceptionType.connectionError:
        throw 'No internet connection';
      default:
        throw 'Something went wrong';
    }
  }
}
