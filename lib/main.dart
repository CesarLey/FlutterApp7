import 'package:flutter/material.dart';
import 'core/theme/theme.dart';
import 'features/max_numbers/presentation/pages/max_numbers_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mayor de 3 Números',
      // Aplicar nuestro tema personalizado
      theme: AppTheme.lightTheme,
      // Ocultar el banner de debug
      debugShowCheckedModeBanner: false,
      // Usar nuestra pantalla principal
      home: const MaxNumbersPage(),
    );
  }
}


