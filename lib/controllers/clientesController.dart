import 'dart:convert';
import 'package:http/http.dart' as http;

class ClientesService {
  final String baseUrl =
      'https://bakendalquilerautos-1.onrender.com/api/clientes';

  Future<http.Response> resgistrarCliente(
      String nombre, String correo, String numLic, String password) async {
    final url = Uri.parse(baseUrl);
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'nombre': nombre,
        'correo': correo,
        'numLic': numLic,
        'password': password,
      }),
    );
    return response;
  }
}
