import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Pantalla de inicio donde el usuario introduce sus datos básicos
/// (nombre, apellido y edad) antes de pasar a términos y condiciones.
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Clave global para validar todos los campos del formulario a la vez
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  /// Valida que un campo de texto no esté vacío y tenga entre 3 y 10 caracteres.
  String? _validateNameField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Este campo debe estar relleno";
    }
    final String trimmed = value.trim();
    if (trimmed.length < 3 || trimmed.length > 10) {
      return "El texto debe tener entre 3 y 10 caracteres";
    }
    return null;
  }

  /// Valida que la edad sea un número entero comprendido entre 18 y 100.
  String? _validateAgeField(String? value) {
    if (value == null || value.isEmpty) {
      return "Este campo debe estar relleno";
    }
    final int? number = int.tryParse(value);
    if (number == null || number < 18 || number > 100) {
      return "La edad debe ser entre 18 y 100";
    }
    return null;
  }

  /// Comprueba el formulario y, si todo es válido, navega a la ruta "/terms".
  void _onGoPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.pushNamed(context, "/terms");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logotipo principal de la aplicación
              Image.asset(
                "assets/images/logo.png",
                width: 250,
                height: 250,
              ),
              const SizedBox(height: 50),

              // Formulario con validación para nombre, apellido y edad
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50),
                      child: TextFormField(
                        keyboardType: TextInputType.name,
                        decoration: const InputDecoration(
                          label: Text("First Name"),
                        ),
                        validator: _validateNameField,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50),
                      child: TextFormField(
                        keyboardType: TextInputType.name,
                        decoration: const InputDecoration(
                          label: Text("Last Name"),
                        ),
                        validator: _validateNameField,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50),
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: const InputDecoration(
                          label: Text("Age"),
                        ),
                        validator: _validateAgeField,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Botón principal para validar el formulario y avanzar a términos
              ElevatedButton.icon(
                icon: const Icon(Icons.gamepad, color: Colors.blue),
                onPressed: _onGoPressed,
                label: const Text(
                  "Go!!",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromRGBO(239, 56, 103, 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}