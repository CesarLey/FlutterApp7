import 'package:flutter/material.dart';

/// Paleta de colores centralizada para la aplicación
/// 
/// Principios aplicados:
/// - SRP: Solo define colores y constantes visuales
/// - DRY: Evita repetición de valores hexadecimales
/// - Mantenibilidad: Cambios de color en un solo lugar
class AppColors {
  // Constructor privado para evitar instanciación
  AppColors._();

  // Color primario de la aplicación
  static const Color primary = Color(0xFF340A6B);
  
  // Colores derivados del primario
  static const Color primaryLight = Color(0xFF5A2C8A);
  static const Color primaryDark = Color(0xFF1F0640);
  
  // Colores de superficie y fondo
  static const Color background = Color(0xFFFFFBFE);
  static const Color surface = Color(0xFFFFFBFE);
  static const Color surfaceVariant = Color(0xFFE7E0EC);
  
  // Colores de estado
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE53935);
  static const Color info = Color(0xFF2196F3);
  
  // Colores de texto
  static const Color textPrimary = Color(0xFF1C1B1F);
  static const Color textSecondary = Color(0xFF49454F);
  static const Color textDisabled = Color(0xFF79747E);
  
  // Colores específicos para números
  static const Color numberInput = Color(0xFF6750A4);
  static const Color numberResult = Color(0xFF340A6B);
  static const Color numberResultBackground = Color(0xFFEADDFF);
  
  // Colores de bordes y divisores
  static const Color outline = Color(0xFF79747E);
  static const Color outlineVariant = Color(0xFFCAC4D0);
}