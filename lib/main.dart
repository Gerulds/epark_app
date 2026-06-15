import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'welcome_screen.dart';

void main() {
  runApp(const EParkApp());
}

class EParkApp extends StatelessWidget {
  const EParkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ePark',
      debugShowCheckedModeBanner: false,
      
      // Inyectamos nuestra hoja de estilos global
      theme: AppTheme.lightTheme,
      
      home: WelcomeScreen(), 
    );
  }
}