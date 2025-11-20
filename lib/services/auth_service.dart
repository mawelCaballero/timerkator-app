import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  // Para Android Emulator usar 10.0.2.2 en lugar de localhost
  static const String baseUrl = 'http://10.0.2.2:3000/v1';

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'user': data['user'],
          'tokens': data['tokens'],
        };
      } else {
        final errorData = jsonDecode(response.body);
        return {
          'success': false,
          'error': errorData['message'] ?? 'Credenciales incorrectas',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Error de conexión: ${e.toString()}',
      };
    }
  }

  Future<Map<String, dynamic>> getUserSettings(String userId, String token) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users/$userId/settings'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'settings': data['settings'],
        };
      } else {
        return {
          'success': false,
          'error': 'Error al obtener configuración',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Error de conexión: ${e.toString()}',
      };
    }
  }

  Future<Map<String, dynamic>> getUserCalendar(String userId, int year, String token) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users/$userId/calendar/$year'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'yearEvents': data,
        };
      } else {
        return {
          'success': false,
          'error': 'Error al obtener calendario',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Error de conexión: ${e.toString()}',
      };
    }
  }
}
