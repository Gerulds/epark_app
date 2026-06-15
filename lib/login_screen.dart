// lib/login_screen.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'core/theme/app_styles.dart'; // <--- Importamos los estilos
import 'pin_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _identifierCtrl = TextEditingController();

  Future<void> _solicitarCodigo() async {
    if (_formKey.currentState!.validate()) {
      try {
        // 1. Capturamos el texto y le quitamos espacios a los lados
        String inputId = _identifierCtrl.text.trim();

        // 2. Lógica mágica: Si no es correo (no tiene @) y no tiene el prefijo (+), le agregamos el de CR.
        if (!inputId.contains('@') && !inputId.startsWith('+')) {
          inputId = '+506$inputId';
        }

        final url = Uri.parse('https://localhost:7073/api/Auth/login');
        
        // 3. OJO AQUÍ: Mandamos el 'inputId' formateado, NO el controller crudo
        final bodyJson = jsonEncode({"identifier": inputId});

        final response = await http.post(
          url,
          headers: {"Content-Type": "application/json"},
          body: bodyJson,
        );

        // Buena práctica: Revisar si la pantalla sigue viva después del await
        if (!mounted) return; 

        if (response.statusCode == 200) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('¡Código enviado exitosamente!'), backgroundColor: Colors.green),
          );
          Navigator.push(
            context,
            // 4. Le pasamos el 'inputId' (ya con el +506) a la siguiente pantalla
            MaterialPageRoute(
              builder: (context) => PinScreen(identifier: inputId)
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('No encontramos este usuario.'), backgroundColor: Colors.red),
          );
        }
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error de conexión: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Iniciar Sesión')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          padding: const EdgeInsets.all(20.0),
          decoration: AppStyles.cajaBlancaFormulario, // <--- Cero CSS chorreado
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Ingresa tu correo o número de teléfono para recibir un código de acceso temporal.',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),
                TextFormField(
                  controller: _identifierCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Correo electrónico o celular'),
                  validator: (val) => val!.isEmpty ? 'Por favor ingresa un dato' : null,
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  onPressed: _solicitarCodigo,
                  child: const Text('Continuar', style: TextStyle(fontSize: 18)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}