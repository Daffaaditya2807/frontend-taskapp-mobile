import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants/api_constant.dart';

class ApiClient {
  const ApiClient({http.Client? client}) : _client = client;

  final http.Client? _client;

  http.Client get client => _client ?? http.Client();

  Future<Map<String, dynamic>> post(
    String endpoint, {
    required Map<String, dynamic> body,
    String? accessToken,
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');

    final response = await client.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        if (accessToken != null && accessToken.isNotEmpty)
          'Authorization': 'Bearer $accessToken',
        ...?headers,
      },
      body: jsonEncode(body),
    );

    final decodedBody = jsonDecode(response.body);

    if (decodedBody is! Map<String, dynamic>) {
      throw Exception('Format response tidak valid');
    }

    if (response.statusCode >= 400) {
      throw Exception(decodedBody['message'] ?? 'Terjadi kesalahan');
    }

    return decodedBody;
  }

  Future<Map<String, dynamic>> get(
    String endpoint, {
    String? accessToken,
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final uri = Uri.parse(
      '${ApiConstants.baseUrl}$endpoint',
    ).replace(queryParameters: queryParameters);

    final response = await client.get(
      uri,
      headers: {
        'Accept': 'application/json',
        if (accessToken != null && accessToken.isNotEmpty)
          'Authorization': 'Bearer $accessToken',
        ...?headers,
      },
    );

    final decodedBody = jsonDecode(response.body);

    if (decodedBody is! Map<String, dynamic>) {
      throw Exception('Format response tidak valid');
    }

    if (response.statusCode >= 400) {
      throw Exception(decodedBody['message'] ?? 'Terjadi kesalahan');
    }

    return decodedBody;
  }

  Future<Map<String, dynamic>> put(
    String endpoint, {
    required Map<String, dynamic> body,
    String? accessToken,
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');

    final response = await client.put(
      url,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        if (accessToken != null && accessToken.isNotEmpty)
          'Authorization': 'Bearer $accessToken',
        ...?headers,
      },
      body: jsonEncode(body),
    );

    final decodedBody = jsonDecode(response.body);

    if (decodedBody is! Map<String, dynamic>) {
      throw Exception('Format response tidak valid');
    }

    if (response.statusCode >= 400) {
      throw Exception(decodedBody['message'] ?? 'Terjadi kesalahan');
    }

    return decodedBody;
  }

  Future<Map<String, dynamic>> delete(
    String endpoint, {
    String? accessToken,
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');

    final response = await client.delete(
      url,
      headers: {
        'Accept': 'application/json',
        if (accessToken != null && accessToken.isNotEmpty)
          'Authorization': 'Bearer $accessToken',
        ...?headers,
      },
    );

    final decodedBody = jsonDecode(response.body);

    if (decodedBody is! Map<String, dynamic>) {
      throw Exception('Format response tidak valid');
    }

    if (response.statusCode >= 400) {
      throw Exception(decodedBody['message'] ?? 'Terjadi kesalahan');
    }

    return decodedBody;
  }
}
