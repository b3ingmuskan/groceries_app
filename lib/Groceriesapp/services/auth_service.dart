import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  // ⭐ BASE URL
  static const String baseUrl = "https://api.escuelajs.co/api/v1";

  // ==========================
  // SIGNUP FUNCTION
  // ==========================
  static Future<bool> signup(String name, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/users"),

        headers: {"Content-Type": "application/json"},

        body: jsonEncode({
          "name": name,

          "email": email,

          "password": password,

          "avatar": "https://i.pravatar.cc/150?img=3",
        }),
      );

      if (response.statusCode == 201) {
        return true;
      } else {
        print("Signup failed:");
        print(response.body);

        return false;
      }
    } catch (e) {
      print("Signup error: $e");

      return false;
    }
  }

  // ==========================
  // LOGIN FUNCTION
  // ==========================
  static Future<String?> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/auth/login"),

        headers: {"Content-Type": "application/json"},

        body: jsonEncode({"email": email, "password": password}),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);

        String token = data["access_token"];

        return token;
      } else {
        print("Login failed:");
        print(response.body);

        return null;
      }
    } catch (e) {
      print("Login error: $e");

      return null;
    }
  }
}
