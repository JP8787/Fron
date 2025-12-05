import 'dart:convert';

/// permite codificar y decodificar datos en formato JSON
import 'package:http/http.dart'
    as http; //alias para referirse a la biblioteca http

class ClientesService {
  //clase encapsula la funcionalidad relacionada con la gestión de clientes
  final String baseUrl =
      'https://bakendalquilerautos-1.onrender.com/api/clientes';

  //Metodo registrar cliente
  Future<http.Response> resgistrarCliente(
      String nombre, String correo, String numLic, String password) async {
    final url =
        Uri.parse('$baseUrl'); //construye la URL para la solicitud de registro
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json'
      }, //especifica que el cuerpo de la solicitud está en formato JSON
      body: jsonEncode({
        //cuerpo de la solicitud codificado en JSON
        'nombre': nombre,
        'correo': correo,
        'numLic': numLic,
        'password': password,
      }),
    );
    return response; //devuelve la respuesta del servidor
  }
}
