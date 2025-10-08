import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/cubit.dart';
import '../widgets/widgets.dart';

/// Pantalla principal para la funcionalidad "Mayor de 3 Números"
/// 
/// Responsabilidades:
/// - Proveer el Cubit a los widgets hijos
/// - Estructurar el layout general con Scaffold
/// - Coordinar los widgets modulares
/// 
/// Principios aplicados:
/// - SRP: Solo se encarga de la estructura general de la pantalla
/// - Composition: Compone widgets más pequeños y especializados
class MaxNumbersPage extends StatelessWidget {
  const MaxNumbersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Crear instancia del Cubit para esta pantalla
      create: (context) => MaxNumbersCubit(),
      child: const _MaxNumbersView(),
    );
  }
}

/// Vista interna que tiene acceso al Cubit
/// Separada para mantener el patrón de Provider/Consumer limpio
class _MaxNumbersView extends StatelessWidget {
  const _MaxNumbersView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar con título y acciones
      appBar: AppBar(
        title: const Text('Mayor de 3 Números'),
        centerTitle: true,
        actions: [
          // Botón para reiniciar toda la funcionalidad
          IconButton(
            onPressed: () => context.read<MaxNumbersCubit>().reset(),
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Reiniciar',
          ),
        ],
      ),
      
      // Cuerpo principal con scroll para adaptabilidad
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Widget para instrucciones
            _InstructionsWidget(),
            
            SizedBox(height: 24),
            
            // Widget para entrada de números
            NumberInputSection(),
            
            SizedBox(height: 32),
            
            // Widget para botones de acción
            ActionButtonsSection(),
            
            SizedBox(height: 32),
            
            // Widget para mostrar el resultado
            ResultDisplaySection(),
          ],
        ),
      ),
    );
  }
}

/// Widget para mostrar instrucciones al usuario
/// 
/// Responsabilidad: Proporcionar contexto y guía al usuario
class _InstructionsWidget extends StatelessWidget {
  const _InstructionsWidget();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Instrucciones',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '1. Ingresa tres números en los campos de abajo\n'
              '2. Presiona "Calcular Mayor" para obtener el resultado\n'
              '3. El número mayor se mostrará en la sección de resultados',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}