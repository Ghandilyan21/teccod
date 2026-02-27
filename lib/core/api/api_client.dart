import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:teccod_task/core/api/api_urls.dart';
import 'package:teccod_task/core/api/refresh_response.dart';
import 'package:teccod_task/core/services/storage.dart';

class ApiClient {
  late final Dio _dio;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiUrls.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        validateStatus: (status) => status != null && status < 600,
      ),
    );
    _dio.interceptors.addAll([_authInterceptor(), _logInterceptor()]);
  }
  Interceptor _authInterceptor() {
    return InterceptorsWrapper(
      onRequest: _onRequest,
      onResponse: _onResponse,
      onError: _onError,
    );
  }

  Interceptor _logInterceptor() {
    return LogInterceptor(
      requestBody: kDebugMode,
      responseBody: kDebugMode,
      logPrint: (o) {
        if (kDebugMode) {
          debugPrint(o.toString());
        }
      },
    );
  }

  Future<void> _onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    String? accessToken = await StorageService.to.readAccessToken();
    if (accessToken != null) {
      options.headers['Access-Token'] = options.headers["Access-Token"] =
          accessToken;
    }

    handler.next(options);
  }

  Future<void> _onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    final status = response.statusCode;
    final req = response.requestOptions;

    // final isRefreshCall = req.path == AppUrls.refreshToken;
    if (status == 401) {
      final token = await _refreshTokenSafely();

      if (token != null) {
        final retryResponse = await _retry(req, token);
        return handler.resolve(retryResponse);
      }
    }

    handler.next(response);
  }

  bool _isRefreshing = false;
  Completer<String?>? _refreshCompleter;
  Future<void> _onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    final status = error.response?.statusCode;
    // final isRefreshCall = error.requestOptions.path == AppUrls.refreshToken;
    if (status == 401) {
      final token = await _refreshTokenSafely();
      if (token != null) {
        return handler.resolve(await _retry(error.requestOptions, token));
      }
    }

    if (status == 401) {
      // Refresh token failed, handle logout if necessary
    }

    handler.next(error);
  }

  Future<String?> _refreshTokenSafely() async {
    if (_isRefreshing) {
      return _refreshCompleter!.future;
    }

    _isRefreshing = true;
    _refreshCompleter = Completer();

    final token = await _refreshToken();

    _refreshCompleter!.complete(token);
    _isRefreshing = false;

    return token;
  }

  Future<String?> _refreshToken() async {
    final refreshDio = Dio(
      BaseOptions(
        baseUrl: ApiUrls.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        validateStatus: (status) => status != null && status < 600,
      ),
    );
    final refreshToken = await StorageService.to.readRefreshToken();
    try {
      final response = await refreshDio.get(
        ApiUrls.refreshToken,
        options: Options(headers: {'Refresh-Token': refreshToken}),
      );

      if (response.statusCode == 200) {
        final data = RefreshResponse.fromMap(response.data);
        await StorageService.to.writeAccessToken(data.accessToken);
        await StorageService.to.writeRefreshToken(data.refreshToken);
        return data.accessToken;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<Response> _retry(RequestOptions req, String token) {
    final options = Options(
      method: req.method,
      headers: {...req.headers, 'Access-Token': token},
      responseType: req.responseType,
      contentType: req.contentType,
      extra: req.extra,
    );

    return _dio.request(
      req.path,
      data: req.data,
      queryParameters: req.queryParameters,
      options: options,
      cancelToken: req.cancelToken,
      onSendProgress: req.onSendProgress,
      onReceiveProgress: req.onReceiveProgress,
    );
  }

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? query,
    Options? options,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: query,
        options: options,
      );
      return response;
      // if (response.data is Map<String, dynamic>) {
      //   return response.data as Map<String, dynamic>;
      // } else {
      //   throw Exception("Invalid response format");
      // }
    } on DioException catch (e) {
      throw Exception(_extractError(e));
    }
  }

  Future<Response<dynamic>> post(
    String path, {
    dynamic body,
    Map<String, dynamic>? query,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: body,
        queryParameters: query,
      );
      return response;
    } on DioException catch (e) {
      throw Exception(_extractError(e));
    }
  }

  String _extractError(DioException e) {
    if (e.response != null) {
      return "API Error (${e.response?.statusCode}): ${e.response?.data}";
    }
    return "Network Error: ${e.message}";
  }
}
