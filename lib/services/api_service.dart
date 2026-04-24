import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../config/env_config.dart';
import '../core/errors/errors.dart';

/// Main API service class for all HTTP requests.
/// Returns [Result] for type-safe error handling.
class ApiService extends GetxService {
  // Base URL from environment config
  String get baseUrl => EnvConfig.apiBaseUrl;

  // HTTP client with timeout
  final http.Client _client = http.Client();
  static const Duration _timeout = Duration(seconds: 30);

  // Auth token (set after login)
  String? _authToken;

  /// Set auth token for authenticated requests
  void setAuthToken(String token) {
    _authToken = token;
  }

  /// Clear auth token on logout
  void clearAuthToken() {
    _authToken = null;
  }

  // Headers
  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    if (_authToken != null) 'Authorization': 'Bearer $_authToken',
  };

  /// GET request - Returns [Result]
  Future<Result<T>> get<T>(
    String endpoint, {
    T Function(dynamic json)? fromJson,
  }) async {
    return _handleRequest(() async {
      final url = '$baseUrl$endpoint';
      developer.log('\n══════════════════════════════════════');
      developer.log('🔵 GET REQUEST');
      developer.log('📍 URL: $url');
      developer.log('🔑 AUTH TOKEN: ${_authToken ?? 'null'}');
      developer.log('══════════════════════════════════════');
      final response = await _client
          .get(Uri.parse(url), headers: _headers)
          .timeout(_timeout);
      return _handleResponse<T>(response, fromJson);
    });
  }

  /// POST request - Returns [Result]
  Future<Result<T>> post<T>(
    String endpoint, {
    Map<String, dynamic>? body,
    T Function(dynamic json)? fromJson,
  }) async {
    return _handleRequest(() async {
      final url = '$baseUrl$endpoint';
      developer.log('\n══════════════════════════════════════');
      developer.log('🟢 POST REQUEST');
      developer.log('📍 URL: $url');
      developer.log(
        '📦 BODY: ${body != null ? const JsonEncoder.withIndent('  ').convert(body) : 'null'}',
      );
      developer.log('══════════════════════════════════════');
      final response = await _client
          .post(
            Uri.parse(url),
            headers: _headers,
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(_timeout);
      return _handleResponse<T>(response, fromJson);
    });
  }

  /// Multipart POST request for file uploads - Returns [Result]
  Future<Result<T>> postMultipart<T>(
    String endpoint, {
    required Map<String, String> fields,
    String? filePath,
    String fileFieldName = 'image',
    T Function(dynamic json)? fromJson,
  }) async {
    return _handleRequest(() async {
      final url = '$baseUrl$endpoint';
      developer.log('\n══════════════════════════════════════');
      developer.log('🟡 POST MULTIPART REQUEST');
      developer.log('📍 URL: $url');
      developer.log(
        '📦 FIELDS: ${const JsonEncoder.withIndent('  ').convert(fields)}',
      );
      developer.log('📎 FILE: ${filePath ?? 'none'}');
      developer.log('══════════════════════════════════════');
      final request = http.MultipartRequest('POST', Uri.parse(url));

      // Add headers
      request.headers.addAll({
        'Accept': 'application/json',
        if (_authToken != null) 'Authorization': 'Bearer $_authToken',
      });

      // Add fields
      request.fields.addAll(fields);

      // Add file if provided
      if (filePath != null) {
        final file = File(filePath);
        if (await file.exists()) {
          request.files.add(
            await http.MultipartFile.fromPath(fileFieldName, filePath),
          );
        }
      }

      // Send request
      final streamedResponse = await request.send().timeout(_timeout);
      final response = await http.Response.fromStream(streamedResponse);

      return _handleResponse<T>(response, fromJson);
    });
  }

  /// Multipart POST request for multiple file uploads - Returns [Result]
  Future<Result<T>> postMultipartWithFiles<T>(
    String endpoint, {
    required Map<String, String> fields,
    List<String> filePaths = const [],
    String fileFieldName = 'images[]',
    T Function(dynamic json)? fromJson,
  }) async {
    return _handleRequest(() async {
      final url = '$baseUrl$endpoint';
      developer.log('\n══════════════════════════════════════');
      developer.log('🟡 POST MULTIPART (MULTI-FILE) REQUEST');
      developer.log('📍 URL: $url');
      developer.log(
        '📦 FIELDS: ${const JsonEncoder.withIndent('  ').convert(fields)}',
      );
      developer.log('📎 FILES: ${filePaths.length} file(s)');
      developer.log('🔑 AUTH TOKEN: ${_authToken ?? 'null'}');
      developer.log('══════════════════════════════════════');
      final request = http.MultipartRequest('POST', Uri.parse(url));

      // Add headers
      request.headers.addAll({
        'Accept': 'application/json',
        if (_authToken != null) 'Authorization': 'Bearer $_authToken',
      });

      // Add fields
      request.fields.addAll(fields);

      // Add multiple files
      for (final filePath in filePaths) {
        final file = File(filePath);
        if (await file.exists()) {
          request.files.add(
            await http.MultipartFile.fromPath(fileFieldName, filePath),
          );
        }
      }

      // Send request
      final streamedResponse = await request.send().timeout(_timeout);
      final response = await http.Response.fromStream(streamedResponse);

      return _handleResponse<T>(response, fromJson);
    });
  }

  /// PUT request - Returns [Result]
  Future<Result<T>> put<T>(
    String endpoint, {
    Map<String, dynamic>? body,
    T Function(dynamic json)? fromJson,
  }) async {
    return _handleRequest(() async {
      final url = '$baseUrl$endpoint';
      developer.log('\n══════════════════════════════════════');
      developer.log('🟠 PUT REQUEST');
      developer.log('📍 URL: $url');
      developer.log(
        '📦 BODY: ${body != null ? const JsonEncoder.withIndent('  ').convert(body) : 'null'}',
      );
      developer.log('══════════════════════════════════════');
      final response = await _client
          .put(
            Uri.parse(url),
            headers: _headers,
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(_timeout);
      return _handleResponse<T>(response, fromJson);
    });
  }

  /// DELETE request - Returns [Result]
  Future<Result<T>> delete<T>(
    String endpoint, {
    T Function(dynamic json)? fromJson,
  }) async {
    return _handleRequest(() async {
      final url = '$baseUrl$endpoint';
      developer.log('\n══════════════════════════════════════');
      developer.log('🔴 DELETE REQUEST');
      developer.log('📍 URL: $url');
      developer.log('══════════════════════════════════════');
      final response = await _client
          .delete(Uri.parse(url), headers: _headers)
          .timeout(_timeout);
      return _handleResponse<T>(response, fromJson);
    });
  }

  /// Handle request with error catching
  Future<Result<T>> _handleRequest<T>(Future<T> Function() request) async {
    try {
      final result = await request();
      return Success(result);
    } on SocketException {
      return const Error(NetworkFailure());
    } on TimeoutException {
      return const Error(TimeoutFailure());
    } on ServerFailure catch (e) {
      return Error(e);
    } on AuthFailure catch (e) {
      return Error(e);
    } catch (e) {
      return Error(UnknownFailure(message: e.toString(), originalError: e));
    }
  }

  /// Handle HTTP response
  T _handleResponse<T>(http.Response response, T Function(dynamic)? fromJson) {
    final statusCode = response.statusCode;

    // Parse response body
    dynamic body;
    try {
      body = jsonDecode(response.body);
    } catch (_) {
      body = response.body;
    }

    // 🖨️ Log response
    developer.log('\n──────────────────────────────────────');
    developer.log('📩 RESPONSE [Status: $statusCode]');
    try {
      developer.log(
        '📄 BODY: ${const JsonEncoder.withIndent('  ').convert(body)}',
      );
    } catch (_) {
      developer.log('📄 BODY: $body');
    }
    developer.log('──────────────────────────────────────');

    // Check for success
    if (statusCode >= 200 && statusCode < 300) {
      if (fromJson != null) {
        return fromJson(body);
      }
      return body as T;
    }

    // Handle specific error codes
    if (statusCode == 401 || statusCode == 403) {
      throw AuthFailure.sessionExpired();
    }

    // Get error message from response
    String message = 'Something went wrong';
    if (body is Map<String, dynamic>) {
      message = body['message'] ?? body['error'] ?? message;
    }

    throw ServerFailure.fromStatusCode(statusCode, message);
  }

  @override
  void onClose() {
    _client.close();
    super.onClose();
  }
}
