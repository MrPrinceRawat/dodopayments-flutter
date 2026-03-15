import 'dart:convert';
import 'package:http/http.dart' as http;
import 'exceptions.dart';

enum DodoEnvironment {
  test('https://test.dodopayments.com'),
  live('https://live.dodopayments.com');

  final String baseUrl;
  const DodoEnvironment(this.baseUrl);
}

class DodoHttpClient {
  final String apiKey;
  final DodoEnvironment environment;
  final http.Client _client;

  DodoHttpClient({
    required this.apiKey,
    this.environment = DodoEnvironment.test,
    http.Client? client,
  }) : _client = client ?? http.Client();

  Map<String, String> get _headers => {
    'Authorization': 'Bearer $apiKey',
    'Content-Type': 'application/json',
  };

  String _url(String path) => '${environment.baseUrl}$path';

  Future<Map<String, dynamic>> get(String path, {Map<String, String>? queryParams}) async {
    var uri = Uri.parse(_url(path));
    if (queryParams != null && queryParams.isNotEmpty) {
      uri = uri.replace(queryParameters: {...uri.queryParameters, ...queryParams});
    }
    final response = await _client.get(uri, headers: _headers);
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> post(String path, {Map<String, dynamic>? body}) async {
    final response = await _client.post(
      Uri.parse(_url(path)),
      headers: _headers,
      body: body != null ? jsonEncode(body) : null,
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> patch(String path, {Map<String, dynamic>? body}) async {
    final response = await _client.patch(
      Uri.parse(_url(path)),
      headers: _headers,
      body: body != null ? jsonEncode(body) : null,
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> put(String path, {Map<String, dynamic>? body}) async {
    final response = await _client.put(
      Uri.parse(_url(path)),
      headers: _headers,
      body: body != null ? jsonEncode(body) : null,
    );
    return _handleResponse(response);
  }

  Future<void> delete(String path) async {
    final response = await _client.delete(Uri.parse(_url(path)), headers: _headers);
    if (response.statusCode >= 400) {
      _throwError(response);
    }
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return {};
      return jsonDecode(response.body) as Map<String, dynamic>;
    }
    _throwError(response);
  }

  Never _throwError(http.Response response) {
    final body = response.body;
    String message;
    try {
      final json = jsonDecode(body);
      message = json['message'] ?? json['error'] ?? body;
    } catch (_) {
      message = body;
    }

    switch (response.statusCode) {
      case 401:
        throw DodoAuthException(message, body: body);
      case 422:
        throw DodoValidationException(message, body: body);
      case 429:
        throw DodoRateLimitException(message, body: body);
      default:
        throw DodoApiException(message, statusCode: response.statusCode, body: body);
    }
  }
}
