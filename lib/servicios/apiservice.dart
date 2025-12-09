import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "https://turismo.practicadeclases.net/api/v1/";
  final Map<String, String> defaultHeaders;

  ApiService({
    this.defaultHeaders = const {'Content-Type': 'application/json'},
  });

  // --- GET (CONSULTAS) ---
  Future<dynamic> get(String endpoint, {Map<String, String>? headers}) async {
    final response = await http.get(
      Uri.parse('$baseUrl$endpoint'),
      headers: {...defaultHeaders, ...?headers},
    );
    return _handleResponse(response);
  }

  // --- POST (GUARDAR NUEVO) ---
  Future<dynamic> post(String endpoint, Map<String, dynamic> body,
      {Map<String, String>? headers}) async {
    final response = await http.post(
      Uri.parse('$baseUrl$endpoint'),
      headers: {...defaultHeaders, ...?headers},
      body: jsonEncode(body),
    );
    return _handleResponse(response);
  }

  // --- PUT (GUARDAR CAMBIOS) ---
  Future<dynamic> put(String endpoint, Map<String, dynamic> body,
      {Map<String, String>? headers}) async {
    final response = await http.put(
      Uri.parse('$baseUrl$endpoint'),
      headers: {...defaultHeaders, ...?headers},
      body: jsonEncode(body),
    );
    return _handleResponse(response);
  }

  // --- DELETE (BORRAR) ---
  Future<dynamic> delete(String endpoint, {Map<String, String>? headers}) async {
    final response = await http.delete(
      Uri.parse('$baseUrl$endpoint'),
      headers: {...defaultHeaders, ...?headers},
    );
    return _handleResponse(response);
  }

  // --- Manejo centralizado de respuestas ---
  dynamic _handleResponse(http.Response response) {
    final statusCode = response.statusCode;
    final body = response.body.isNotEmpty ? jsonDecode(response.body) : null;

    if (statusCode >= 200 && statusCode < 300) {
      return body;
    } else {
      throw ApiException(
        statusCode: statusCode,
        message: body?['message'] ?? 'Error inesperado del servidor',
        data: body,
      );
    }
  }
}

// --- Clase para manejar errores personalizados ---
class ApiException implements Exception {
  final int statusCode;
  final String message;
  final dynamic data;

  ApiException({
    required this.statusCode,
    required this.message,
    this.data,
  });

  @override
  String toString() => 'ApiException($statusCode): $message';
}
