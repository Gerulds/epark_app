import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pinput/pinput.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_styles.dart';

class PinScreen extends StatefulWidget {
  // Variable para recibir el correo/teléfono de la pantalla anterior
  final String identifier;

  const PinScreen({super.key, required this.identifier});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final TextEditingController _pinController = TextEditingController();
  bool _recordarPin = false;
  bool _isLoading = false; // Para evitar doble clic

  Future<void> _validarPin() async {
    if (_pinController.text.length == 4) {
      setState(() => _isLoading = true);

      try {
        final url = Uri.parse('https://localhost:7073/api/Auth/verify');
        final bodyJson = jsonEncode({
          "identifier": widget.identifier, // El dato que viene de la pantalla de Login
          "code": _pinController.text      // El PIN de los 4 cuadritos
        });

        final response = await http.post(
          url,
          headers: {"Content-Type": "application/json"},
          body: bodyJson,
        );

        if (response.statusCode == 200) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('¡Inicio de sesión exitoso!'), backgroundColor: Colors.green),
          );
          
          // TODO: Aquí navegaremos a la Pantalla Principal (El Mapa de Parqueos)
          
        } else {
          // El API devolvió 400 (Bad Request) por PIN incorrecto o vencido
          final jsonResponse = jsonDecode(response.body);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(jsonResponse['message']), backgroundColor: Colors.red),
          );
          _pinController.clear(); // Limpiamos los cuadritos para que intente de nuevo
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error de conexión: $e'), backgroundColor: Colors.red),
        );
      } finally {
        setState(() => _isLoading = false);
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor ingresá los 4 dígitos.'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio de sesión')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            padding: const EdgeInsets.all(20.0),
            decoration: AppStyles.cajaBlancaFormulario,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Ingresá tu PIN de acceso.',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 25),
                Center(
                  child: Pinput(
                    length: 4,
                    controller: _pinController,
                    defaultPinTheme: AppStyles.defaultPinTheme,
                    focusedPinTheme: AppStyles.focusedPinTheme,
                    autofocus: true, // Hace que el teclado salte automáticamente al entrar a la pantalla
                    onCompleted: (pin) => _validarPin(),
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Recordar sesión', style: TextStyle(fontSize: 18, color: Colors.grey)),
                    Switch(
                      value: _recordarPin,
                      activeColor: AppColors.primary,
                      onChanged: (bool value) {
                        setState(() {
                          _recordarPin = value;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Al activar no tendrás que ingresar un nuevo código en cada acceso.',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: _isLoading ? null : _validarPin,
                  child: _isLoading 
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Continuar', style: TextStyle(fontSize: 18, color: Colors.white)),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
                        ],
                      ),
                ),
                const SizedBox(height: 25),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Iniciá sesión con otra cuenta',
                    style: TextStyle(fontSize: 16, color: AppColors.primary, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}