// lib/core/theme/app_styles.dart
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'app_colors.dart';

class AppStyles {
  // .caja-blanca-formulario
  static BoxDecoration cajaBlancaFormulario = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(15),
  );

  // Estilo base para los cuadritos del PIN
  static PinTheme defaultPinTheme = PinTheme(
    width: 65,
    height: 65,
    textStyle: const TextStyle(
      fontSize: 24, 
      color: AppColors.textDark, 
      fontWeight: FontWeight.bold
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.greyBorder),
    ),
  );

  // Estilo para el cuadrito del PIN cuando está enfocado (seleccionado)
  static PinTheme focusedPinTheme = defaultPinTheme.copyDecorationWith(
    border: Border.all(color: AppColors.primary, width: 2),
  );
}