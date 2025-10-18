import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:uts_microservices_raysha/models/ModelAuth.dart';



class AuthApi {
  static const baseUrl = 'http://10.126.140.70:8085'; // sesuaikan

  static Future<AuthResponse?> login(String username, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/login.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (res.statusCode == 200) {
      return AuthResponse.fromJson(jsonDecode(res.body));
    }
    return null;
  }

  static Future<AuthResponse?> register(String username, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/register.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (res.statusCode == 200) {
      return AuthResponse.fromJson(jsonDecode(res.body));
    }
    return null;
  }
}

