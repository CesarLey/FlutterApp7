import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/cubit.dart';

/// Sección para mostrar el resultado del cálculo
/// 
/// Responsabilidades:
/// - Mostrar el número mayor calculado
/// - Mostrar los números ingresados para referencia
/// - Manejar diferentes estados (inicial, cargando, resultado, error)
/// - Proporcionar animaciones y transiciones suaves
/// 
/// Principios aplicados:
/// - SRP: Solo se encarga de mostrar resultados
/// - State Management: Reacciona a cambios de estado del Cubit
class ResultDisplaySection extends StatelessWidget {
  const ResultDisplaySection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MaxNumbersCubit, MaxNumbersState>(
      // Listener para manejar efectos secundarios (SnackBars, etc.)
      listener: (context, state) {
        if (state is MaxNumbersError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.white),
                  const SizedBox(width: 8),
                  Expanded(child: Text(state.message)),
                ],
              ),
              backgroundColor: Theme.of(context).colorScheme.error,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      
      // Builder para construir la UI según el estado
      builder: (context, state) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Título de la sección
                Row(
                  children: [
                    Icon(
                      Icons.analytics_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Resultado',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Contenido según el estado
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _buildStateContent(context, state),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStateContent(BuildContext context, MaxNumbersState state) {
    if (state is MaxNumbersInitial) {
      return const _InitialStateWidget();
    } else if (state is MaxNumbersLoading) {
      return const _LoadingStateWidget();
    } else if (state is MaxNumbersLoaded) {
      return _LoadedStateWidget(state: state);
    } else if (state is MaxNumbersError) {
      return _ErrorStateWidget(error: state.message);
    }
    
    return const _InitialStateWidget();
  }
}

/// Widget para el estado inicial (sin datos)
/// 
/// Responsabilidad: Mostrar mensaje de bienvenida y guía inicial
class _InitialStateWidget extends StatelessWidget {
  const _InitialStateWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          Icons.calculate_outlined,
          size: 64,
          color: Theme.of(context).colorScheme.outline,
        ),
        const SizedBox(height: 16),
        Text(
          'Bienvenido',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Ingresa tres números arriba para comenzar el cálculo',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

/// Widget para el estado de carga
/// 
/// Responsabilidad: Mostrar indicador de progreso durante el cálculo
class _LoadingStateWidget extends StatelessWidget {
  const _LoadingStateWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(
            Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Calculando el número mayor...',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Por favor espera un momento',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// Widget para mostrar los datos y resultado
/// 
/// Responsabilidad: Mostrar números ingresados y el resultado del cálculo
class _LoadedStateWidget extends StatelessWidget {
  const _LoadedStateWidget({required this.state});

  final MaxNumbersLoaded state;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Mostrar números ingresados si existen
        if (state.enteredNumbers.isNotEmpty) ...[
          _NumbersDisplayWidget(numbers: state.enteredNumbers),
          const SizedBox(height: 24),
        ],
        
        // Mostrar resultado si existe
        if (state.maxNumber != null) ...[
          _ResultWidget(maxNumber: state.maxNumber!),
        ] else if (state.allNumbersEntered) ...[
          _ReadyToCalculateWidget(),
        ] else ...[
          _PartialDataWidget(
            completedCount: state.enteredNumbers.length,
            totalCount: 3,
          ),
        ],
      ],
    );
  }
}

/// Widget para mostrar los números ingresados
/// 
/// Responsabilidad: Mostrar de forma clara los números que el usuario ingresó
class _NumbersDisplayWidget extends StatelessWidget {
  const _NumbersDisplayWidget({required this.numbers});

  final List<double> numbers;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Números ingresados:',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: numbers.map((number) {
              return Chip(
                label: Text(
                  number.toString(),
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                labelStyle: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

/// Widget para mostrar el resultado final
/// 
/// Responsabilidad: Destacar visualmente el número mayor calculado
class _ResultWidget extends StatelessWidget {
  const _ResultWidget({required this.maxNumber});

  final double maxNumber;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primaryContainer,
            Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            Icons.emoji_events_rounded,
            size: 32,
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
          const SizedBox(height: 12),
          Text(
            'El número mayor es:',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            maxNumber.toString(),
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              color: Theme.of(context).colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/// Widget para cuando está listo para calcular
/// 
/// Responsabilidad: Indicar que todos los números están listos para el cálculo
class _ReadyToCalculateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondaryContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(
            Icons.check_circle_outline_rounded,
            size: 48,
            color: Theme.of(context).colorScheme.onSecondaryContainer,
          ),
          const SizedBox(height: 12),
          Text(
            '¡Todos los números ingresados!',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Presiona "Calcular Mayor" para ver el resultado',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Widget para datos parciales
/// 
/// Responsabilidad: Mostrar progreso cuando solo algunos números están ingresados
class _PartialDataWidget extends StatelessWidget {
  const _PartialDataWidget({
    required this.completedCount,
    required this.totalCount,
  });

  final int completedCount;
  final int totalCount;

  @override
  Widget build(BuildContext context) {
    final remaining = totalCount - completedCount;
    
    return Column(
      children: [
        Icon(
          Icons.pending_outlined,
          size: 48,
          color: Theme.of(context).colorScheme.outline,
        ),
        const SizedBox(height: 12),
        Text(
          completedCount > 0 
              ? 'Progreso: $completedCount/$totalCount números'
              : 'Esperando números...',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          completedCount > 0
              ? 'Faltan $remaining números más'
              : 'Comienza ingresando el primer número',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// Widget para mostrar errores
/// 
/// Responsabilidad: Mostrar mensajes de error de forma clara y amigable
class _ErrorStateWidget extends StatelessWidget {
  const _ErrorStateWidget({required this.error});

  final String error;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          Icons.error_outline_rounded,
          size: 64,
          color: Theme.of(context).colorScheme.error,
        ),
        const SizedBox(height: 16),
        Text(
          'Oops, algo salió mal',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Theme.of(context).colorScheme.error,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          error,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}