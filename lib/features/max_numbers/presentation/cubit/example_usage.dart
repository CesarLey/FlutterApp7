import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit.dart';

/// Ejemplo de cómo usar el MaxNumbersCubit en un widget
/// 
/// Este archivo muestra las mejores prácticas para:
/// - Proveer el Cubit
/// - Escuchar cambios de estado
/// - Interactuar con el Cubit desde la UI
class ExampleUsage extends StatelessWidget {
  const ExampleUsage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Crear una instancia del Cubit
      create: (context) => MaxNumbersCubit(),
      child: const _MaxNumbersView(),
    );
  }
}

class _MaxNumbersView extends StatelessWidget {
  const _MaxNumbersView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mayor de 3 Números'),
        actions: [
          // Botón para reiniciar
          IconButton(
            onPressed: () => context.read<MaxNumbersCubit>().reset(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Campos de entrada
            _buildNumberInputs(),
            const SizedBox(height: 24),
            
            // Botones de acción
            _buildActionButtons(),
            const SizedBox(height: 24),
            
            // Resultado
            _buildResult(),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberInputs() {
    return BlocBuilder<MaxNumbersCubit, MaxNumbersState>(
      builder: (context, state) {
        final cubit = context.read<MaxNumbersCubit>();
        final data = cubit.currentData;
        
        return Column(
          children: [
            // Primer número
            TextField(
              decoration: const InputDecoration(
                labelText: 'Primer número',
                hintText: 'Ingresa el primer número',
              ),
              keyboardType: TextInputType.number,
              onChanged: cubit.updateFirstNumber,
            ),
            const SizedBox(height: 16),
            
            // Segundo número
            TextField(
              decoration: const InputDecoration(
                labelText: 'Segundo número',
                hintText: 'Ingresa el segundo número',
              ),
              keyboardType: TextInputType.number,
              onChanged: cubit.updateSecondNumber,
            ),
            const SizedBox(height: 16),
            
            // Tercer número
            TextField(
              decoration: const InputDecoration(
                labelText: 'Tercer número',
                hintText: 'Ingresa el tercer número',
              ),
              keyboardType: TextInputType.number,
              onChanged: cubit.updateThirdNumber,
            ),
            
            // Indicador de progreso
            if (data != null) ...[
              const SizedBox(height: 8),
              Text(
                'Campos completados: ${cubit.completedFields}/3',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _buildActionButtons() {
    return BlocBuilder<MaxNumbersCubit, MaxNumbersState>(
      builder: (context, state) {
        final cubit = context.read<MaxNumbersCubit>();
        
        return Row(
          children: [
            // Botón calcular
            Expanded(
              child: ElevatedButton(
                onPressed: cubit.canCalculate ? cubit.calculateMaxNumber : null,
                child: const Text('Calcular Mayor'),
              ),
            ),
            const SizedBox(width: 16),
            
            // Botón limpiar
            Expanded(
              child: OutlinedButton(
                onPressed: cubit.completedFields > 0 ? cubit.clear : null,
                child: const Text('Limpiar'),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildResult() {
    return BlocConsumer<MaxNumbersCubit, MaxNumbersState>(
      // Listener para acciones (SnackBars, navegación, etc.)
      listener: (context, state) {
        if (state is MaxNumbersError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      // Builder para construir la UI basada en el estado
      builder: (context, state) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  'Resultado',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                
                // Mostrar contenido según el estado
                if (state is MaxNumbersInitial) ...[
                  const Text('Ingresa tres números para comenzar'),
                ] else if (state is MaxNumbersLoading) ...[
                  const CircularProgressIndicator(),
                  const SizedBox(height: 8),
                  const Text('Calculando...'),
                ] else if (state is MaxNumbersLoaded) ...[
                  _buildLoadedContent(context, state),
                ] else if (state is MaxNumbersError) ...[
                  Icon(
                    Icons.error_outline,
                    color: Theme.of(context).colorScheme.error,
                    size: 48,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Error: ${state.message}',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoadedContent(BuildContext context, MaxNumbersLoaded state) {
    return Column(
      children: [
        // Mostrar números ingresados
        if (state.enteredNumbers.isNotEmpty) ...[
          Text(
            'Números ingresados:',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 4),
          Text(
            state.enteredNumbers.join(', '),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
        ],
        
        // Mostrar resultado si existe
        if (state.maxNumber != null) ...[
          Text(
            'El número mayor es:',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${state.maxNumber}',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ] else if (state.allNumbersEntered) ...[
          const Text('Presiona "Calcular Mayor" para ver el resultado'),
        ] else ...[
          Text(
            'Faltan ${3 - state.enteredNumbers.length} números por ingresar',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ],
    );
  }
}