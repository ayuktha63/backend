import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_config.dart';

/// A backend error response (`exception/ApiError.java`'s `{status, error, message, path,
/// timestamp}` shape) surfaced as a Dart exception, or a network-level failure with no such body.
class ApiException implements Exception {
  ApiException(this.statusCode, this.message);

  /// 0 for a network failure (no response at all — offline, DNS, connection refused, timeout).
  final int statusCode;
  final String message;

  bool get isNetworkFailure => statusCode == 0;

  @override
  String toString() => 'ApiException($statusCode, $message)';
}

/// Thin JSON wrapper around `Doctrip-backend`'s REST API. Stateless — callers pass the bearer
/// token per call; nothing here persists a session (that's `SessionController`'s job).
class ApiClient {
  const ApiClient();

  Uri _uri(String path) => Uri.parse('${ApiConfig.baseUrl}$path');

  Map<String, String> _headers(String? bearerToken) => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    if (bearerToken != null) 'Authorization': 'Bearer $bearerToken',
  };

  Future<Map<String, dynamic>> getJson(String path, {String? bearerToken}) async {
    final res = await _send(() => http.get(_uri(path), headers: _headers(bearerToken)));
    return _decodeObject(res);
  }

  /// For endpoints that return a JSON array (discovery lists, appointment-request lists).
  Future<List<dynamic>> getJsonList(String path, {String? bearerToken}) async {
    final res = await _send(() => http.get(_uri(path), headers: _headers(bearerToken)));
    return _decodeList(res);
  }

  Future<Map<String, dynamic>> postJsonExpectObject(String path, Map<String, dynamic> body, {String? bearerToken}) =>
      postJson(path, body, bearerToken: bearerToken);

  Future<Map<String, dynamic>> postJson(String path, Map<String, dynamic> body, {String? bearerToken}) async {
    final res = await _send(
      () => http.post(_uri(path), headers: _headers(bearerToken), body: jsonEncode(body)),
    );
    return _decodeObject(res);
  }

  /// For endpoints that return 204 No Content (resend OTP, logout).
  Future<void> postNoContent(String path, Map<String, dynamic> body, {String? bearerToken}) async {
    await _send(() => http.post(_uri(path), headers: _headers(bearerToken), body: jsonEncode(body)));
  }

  Future<http.Response> _send(Future<http.Response> Function() request) async {
    try {
      return await request().timeout(const Duration(seconds: 15));
    } on TimeoutException {
      throw ApiException(0, 'The request timed out. Check your connection and try again.');
    } catch (_) {
      throw ApiException(0, 'Could not reach the server. Check your connection and try again.');
    }
  }

  Map<String, dynamic> _decodeObject(http.Response res) {
    if (res.statusCode >= 200 && res.statusCode < 300) {
      if (res.body.isEmpty) return const {};
      return jsonDecode(res.body) as Map<String, dynamic>;
    }
    throw ApiException(res.statusCode, _errorMessage(res));
  }

  List<dynamic> _decodeList(http.Response res) {
    if (res.statusCode >= 200 && res.statusCode < 300) {
      if (res.body.isEmpty) return const [];
      return jsonDecode(res.body) as List<dynamic>;
    }
    throw ApiException(res.statusCode, _errorMessage(res));
  }

  String _errorMessage(http.Response res) {
    String message = 'Something went wrong. Please try again.';
    try {
      final body = jsonDecode(res.body) as Map<String, dynamic>;
      message = body['message'] as String? ?? message;
    } catch (_) {
      // Non-JSON error body (e.g. a proxy/500 page) — keep the generic message.
    }
    return message;
  }
}
