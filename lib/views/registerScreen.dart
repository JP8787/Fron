import 'package:flutter/material.dart';
import 'package:flutter_application_6/controllers/clientesController.dart';
import 'package:flutter_application_6/views/loginScreen.dart';

class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {
  // Colores coherentes con LoginScreen
  final Color fondo = const Color(0xFFAFDDFF);
  final Color encabezado = const Color(0xFF60B5FF);
  final Color campos = const Color(0xFFFFECDB);
  final Color boton = const Color(0xFFFF9149);
  final Color texto = const Color(0xFF222222);
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nombresController = TextEditingController();
  final TextEditingController _correoController = TextEditingController();
  final TextEditingController _licenciaController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _validarPasswordController =
      TextEditingController();
  final ClientesService clientesService = ClientesService();

  void resgistarCliente() async {
    final nombre = _nombresController.text.trim();
    final correo = _correoController.text.trim();
    final numLic = _licenciaController.text.trim();
    final validarPassword = _validarPasswordController.text;

    // Validar que todos los campos estén llenos
    if (nombre.isEmpty ||
        correo.isEmpty ||
        numLic.isEmpty ||
        _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, complete todos los campos'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (_passwordController.text != validarPassword) {
      // Mostrar mensaje de error si las contraseñas no coinciden
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Las contraseñas no coinciden')),
      );
      return;
    }

    try {
      print("Enviando: nombre=$nombre, correo=$correo, numLic=$numLic");
      final response = await ClientesService()
          .resgistrarCliente(nombre, correo, numLic, _passwordController.text);
      print("Status code: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Registro exitoso
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('¡Registro exitoso!'),
            backgroundColor: Colors.green,
          ),
        );
        // Navegar al login después de registrarse
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      } else {
        // Error del servidor
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al registrar: ${response.body}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // Manejar errores de red u otros errores
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al registrar: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: ListView(
            shrinkWrap: true,
            children: [
              // Icono en la parte superior
              Icon(
                Icons.person_add,
                size: 80,
                color: encabezado,
              ),
              const SizedBox(height: 16.0),

              // Texto "Empecemos"
              Text(
                "Empecemos",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: encabezado,
                ),
              ),
              const SizedBox(height: 8.0),

              // Texto "Crear una nueva cuenta"
              Text(
                "Crear una nueva cuenta",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: texto.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 32.0),

              // Campo de nombre completo
              TextFormField(
                controller: _nombresController,
                style: TextStyle(color: texto),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: campos,
                  labelText: 'Nombre completo',
                  labelStyle: TextStyle(color: texto),
                  prefixIcon: Icon(Icons.person, color: encabezado),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16.0),

              // Campo de correo electrónico
              TextFormField(
                controller: _correoController,
                validator: (value) => value!.isEmpty ? "Digite su Email" : null,
                style: TextStyle(color: texto),
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: campos,
                  labelText: 'Correo electrónico',
                  labelStyle: TextStyle(color: texto),
                  prefixIcon: Icon(Icons.email, color: encabezado),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16.0),
              // Campo de correo electrónico
              TextField(
                controller: _licenciaController,
                style: TextStyle(color: texto),
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: campos,
                  labelText: 'Numero de licencia',
                  labelStyle: TextStyle(color: texto),
                  prefixIcon:
                      Icon(Icons.accessibility_sharp, color: encabezado),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16.0),

              // Campo de contraseña
              TextField(
                controller: _passwordController,
                obscureText: true,
                style: TextStyle(color: texto),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: campos,
                  labelText: 'Contraseña',
                  labelStyle: TextStyle(color: texto),
                  prefixIcon: Icon(Icons.lock, color: encabezado),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16.0),

              // Campo de confirmación de contraseña
              TextField(
                controller: _validarPasswordController,
                obscureText: true,
                style: TextStyle(color: texto),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: campos,
                  labelText: 'Confirmar contraseña',
                  labelStyle: TextStyle(color: texto),
                  prefixIcon: Icon(Icons.lock, color: encabezado),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 32.0),

              // Botón de registro
              ElevatedButton(
                onPressed: () {
                  resgistarCliente();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: boton,
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text(
                  'Registrarse',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
              const SizedBox(height: 16.0),

              // Texto para iniciar sesión
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("¿Ya tienes una cuenta? ",
                      style: TextStyle(color: texto)),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => LoginScreen()));
                    },
                    child: Text(
                      "Iniciar sesión",
                      style: TextStyle(
                        color: encabezado,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
