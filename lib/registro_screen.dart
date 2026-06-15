import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl_phone_field/intl_phone_field.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _apellidoCtrl = TextEditingController();
  final TextEditingController _correoCtrl = TextEditingController();
  final TextEditingController _confirmaCorreoCtrl = TextEditingController();
  
  String _telefonoCompleto = '';

  Future<void> _registrarUsuario() async {
    if (_formKey.currentState!.validate()) {
      try {
        final url = Uri.parse('https://localhost:7073/api/Auth/register');
        final bodyJson = jsonEncode({
          "firstName": _nombreCtrl.text,
          "lastName": _apellidoCtrl.text,
          "email": _correoCtrl.text,
          "phoneNumber": _telefonoCompleto
        });

        final response = await http.post(
          url,
          headers: {"Content-Type": "application/json"},
          body: bodyJson,
        );

        if (response.statusCode == 200) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('¡Usuario registrado en la base de datos!'), 
              backgroundColor: Colors.green
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('El correo o teléfono ya están registrados.'), 
              backgroundColor: Colors.red
            ),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error de conexión con el servidor: $e'), 
            backgroundColor: Colors.red
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // NOTA: El color celeste de fondo ahora se aplica automáticamente desde AppTheme
      appBar: AppBar(
        // NOTA: El color azul, letras blancas y centrado ya vienen automáticos del AppTheme
        title: const Text('Registro'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Ingrese la información y cree su cuenta.',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 20),

                  TextFormField(
                    controller: _nombreCtrl,
                    decoration: const InputDecoration(labelText: 'Nombre'),
                    validator: (val) => val!.isEmpty ? 'Requerido' : null,
                  ),
                  const SizedBox(height: 15),

                  TextFormField(
                    controller: _apellidoCtrl,
                    decoration: const InputDecoration(labelText: 'Apellido'),
                    validator: (val) => val!.isEmpty ? 'Requerido' : null,
                  ),
                  const SizedBox(height: 15),

                  TextFormField(
                    controller: _correoCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Correo electrónico'),
                    validator: (val) {
                      if (val!.isEmpty || !val.contains('@')) return 'Correo inválido';
                      return null;
                    },
                  ),
                  const SizedBox(height: 15),

                  TextFormField(
                    controller: _confirmaCorreoCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Confirma tu correo electrónico'),
                    validator: (val) {
                      if (val != _correoCtrl.text) return 'Los correos no coinciden';
                      return null;
                    },
                  ),
                  const SizedBox(height: 15),

                  IntlPhoneField(
                    decoration: const InputDecoration(labelText: 'Número de celular'),
                    initialCountryCode: 'CR',
                    onChanged: (phone) {
                      _telefonoCompleto = phone.completeNumber;
                    },
                  ),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: _registrarUsuario,
                    // NOTA: Los colores, rellenos y bordes del botón vienen del AppTheme
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Continuar', style: TextStyle(fontSize: 18, color: Colors.white)),
                        SizedBox(width: 10),
                        Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}