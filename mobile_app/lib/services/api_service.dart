import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://localhost:3000/api";

  static Future<String?> login(String email, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body)["token"];
    }
    return null;
  }

  static Future<List<dynamic>> getProductos() async {
    final response = await http.get(Uri.parse("$baseUrl/productos"));
    return jsonDecode(response.body);
  }

  static Future<bool> enviarPedido(Map<String, dynamic> pedido) async {
    final response = await http.post(
      Uri.parse("$baseUrl/pedidos"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(pedido),
    );
    return response.statusCode == 201;
  }
}
