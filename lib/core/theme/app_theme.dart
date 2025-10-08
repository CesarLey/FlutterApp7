import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'text_styles.dart';
import 'component_themes.dart';

/// Configuración principal de temas para la aplicación
/// Implementa Material Design 3 y centraliza toda la configuración visual
/// 
/// Principios aplicados:
/// - SRP: Solo se encarga de la configuración de temas
/// - OCP: Fácil extensión para temas adicionales (dark mode)
class AppTheme {
  // Constructor privado para evitar instanciación
  AppTheme._();

  /// Tema principal de la aplicación (Light Theme)
  static ThemeData get lightTheme {
    return ThemeData(
      // Material Design 3
      useMaterial3: true,
      
      // Esquema de colores basado en el color primario #340A6B
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ),
      
      // Configuración de AppBar
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
      
      // Configuración de Scaffold
      scaffoldBackgroundColor: AppColors.background,
      
      // Temas de componentes personalizados
      elevatedButtonTheme: ComponentThemes.elevatedButtonTheme,
      outlinedButtonTheme: ComponentThemes.outlinedButtonTheme,
      inputDecorationTheme: ComponentThemes.inputDecorationTheme,
      cardTheme: ComponentThemes.cardTheme,
      
      // Tipografía personalizada
      textTheme: AppTextStyles.textTheme,
      
      // Configuración adicional
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }

  /// Tema oscuro (preparado para futuras implementaciones)
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
      ),
      textTheme: AppTextStyles.textTheme,
    );
  }
}