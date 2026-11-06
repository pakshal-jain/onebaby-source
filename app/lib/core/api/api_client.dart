import 'dart:convert';
import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../storage/storage_service.dart';

const _baseUrl = 'https://obaby-api.ubikon.in';

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;

  late final Dio _dio;

  ApiClient._internal() {
    _dio = Dio(BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await StorageService().getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) {
        if (error.response?.statusCode == 401) {
          StorageService().clearSession();
        }
        handler.next(error);
      },
    ));
  }
  Future<dynamic> get(String path, {Map<String, dynamic>? params}) async {
    developer.log(
      '🌐 GET Request Started',
      name: 'API',
      time: DateTime.now(),
    );

    developer.log(
      'URL => ${_dio.options.baseUrl}$path',
      name: 'API',
    );

    if (params != null && params.isNotEmpty) {
      developer.log(
        '📦 Query Parameters: ${_prettyPrintJson(params)}',
        name: 'API',
      );
    }

    final startTime = DateTime.now();

    try {
      final res = await _dio.get(path, queryParameters: params);
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime).inMilliseconds;

      developer.log(
        '✅ GET Request Success',
        name: 'API',
        time: endTime,
      );

      developer.log(
        '⏱️ Duration: ${duration}ms',
        name: 'API',
      );

      developer.log(
        '📊 Status Code: ${res.statusCode}',
        name: 'API',
      );

      return res.data;
    } catch (e, stackTrace) {
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime).inMilliseconds;

      developer.log(
        ' $path ❌ GET Request Failed',
        name: 'API',
        time: endTime,
        error: e,
        stackTrace: stackTrace,
      );

      developer.log(
        '⏱️ Duration: ${duration}ms',
        name: 'API',
      );

      developer.log(
        '🔍 Error Details: $e',
        name: 'API',
      );

      rethrow;
    }
  }

  String _prettyPrintJson(dynamic data) {
    try {
      if (data is Map || data is List) {
        const encoder = JsonEncoder.withIndent('  ');
        return encoder.convert(data);
      }
      return data.toString();
    } catch (e) {
      return data.toString();
    }
  }

  Future<dynamic> post(
      String path, {
        dynamic data,
        Options? options,
        CancelToken? cancelToken,
      }) async {
    try {
      debugPrint('');
      debugPrint(
        '══════════ API POST REQUEST ══════════',
      );
      debugPrint(
        'URL => ${_dio.options.baseUrl}$path',
      );
      debugPrint('METHOD => POST');
      final response = await _dio.post(
        path,
        data: data,
        options: options,
        cancelToken: cancelToken,
      );

      debugPrint(
        '══════════ API POST ${response.statusCode} ══════════',
      );

      return response.data;
    } on DioException catch (e) {
      debugPrint('');
      debugPrint(
        '══════════ API POST FAILED ══════════',
      );
      debugPrint(
        'URL => ${e.requestOptions.uri}',
      );
      debugPrint(
        'STATUS CODE => ${e.response?.statusCode}',
      );
      debugPrint(
        'MESSAGE => ${e.message}',
      );

      debugPrint(
        '══════════════════════════════════════',
      );

      rethrow;
    } catch (e, stackTrace) {
      debugPrint('');
      debugPrint(
        '══════════ UNKNOWN ERROR ══════════',
      );
      debugPrint(e.toString());
      debugPrint(
        stackTrace.toString(),
      );
      debugPrint(
        '═══════════════════════════════════',
      );

      rethrow;
    }
  }

  Future<dynamic> put(String path, {dynamic data}) async {
    final res = await _dio.put(path, data: data);
    return res.data;
  }

  Future<dynamic> patch(String path, {dynamic data}) async {
    final res = await _dio.patch(path, data: data);
    return res.data;
  }

  Future<dynamic> delete(String path, {dynamic data}) async {
    final res = await _dio.delete(path, data: data);
    return res.data;
  }
}
