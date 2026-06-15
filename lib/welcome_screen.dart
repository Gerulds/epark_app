import 'package:flutter/material.dart';
import 'registro_screen.dart'; // Importamos tu Pantalla 3 para poder viajar a ella
import 'login_screen.dart'; //Importamos tu Pantalla 3 para poder viajar a ella

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Fondo blanco limpio para el landing
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Logo de la App (Usamos un ícono nativo como placeholder)
              const Icon(
                Icons.local_parking_rounded,
                size: 120,
                color: Color(0xFF00839B),
              ),
              const SizedBox(height: 40),

              // 2. Textos de bienvenida
              const Text(
                'Bienvenido a ePark',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00839B),
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'La forma más inteligente de gestionar tu parqueo en la ciudad.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 60),

              // 3. Botón Principal: Registro
              ElevatedButton(
                onPressed: () {
                  // MAGIA AQUÍ: Así se viaja de una pantalla a otra en Flutter
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RegistroScreen()),
                  );
                },
                child: const Text(
                  'Quiero registrarme',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),

              // 4. Botón Secundario: Login
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  side: const BorderSide(
                    color: Color(0xFF00839B),
                    width: 2,
                  ), // Borde azul
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Ya soy usuario',
                  style: TextStyle(fontSize: 18, color: Color(0xFF00839B)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
