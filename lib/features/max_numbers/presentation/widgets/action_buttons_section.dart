import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/cubit.dart';

/// Sección de botones de acción para calcular y limpiar
/// 
/// Responsabilidades:
/// - Proporcionar botón para calcular el número mayor
/// - Proporcionar botón para limpiar los campos
/// - Manejar estados de carga y habilitación de botones
/// - Mostrar feedback visual apropiado
/// 
/// Principios aplicados:
/// - SRP: Solo maneja las acciones principales
/// - Responsive: Botones adaptativos según el estado
class ActionButtonsSection extends StatelessWidget {
  const ActionButtonsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MaxNumbersCubit, MaxNumbersState>(
      builder: (context, state) {
        final cubit = context.read<MaxNumbersCubit>();
        final isLoading = state is MaxNumbersLoading;
        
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
                      Icons.calculate_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Acciones',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Botones principales
                Row(
                  children: [
                    // Botón calcular
                    Expanded(
                      flex: 2,
                      child: _CalculateButton(
                        onPressed: cubit.canCalculate && !isLoading
                            ? cubit.calculateMaxNumber
                            : null,
                        isLoading: isLoading,
                      ),
                    ),
                    
                    const SizedBox(width: 12),
                    
                    // Botón limpiar
                    Expanded(
                      child: _ClearButton(
                        onPressed: cubit.completedFields > 0 && !isLoading
                            ? cubit.clear
                            : null,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                // Mensaje de estado
                _ActionStatusMessage(
                  canCalculate: cubit.canCalculate,
                  completedFields: cubit.completedFields,
                  isLoading: isLoading,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Botón principal para calcular el número mayor
/// 
/// Responsabilidad: Ejecutar el cálculo con feedback visual apropiado
class _CalculateButton extends StatelessWidget {
  const _CalculateButton({
    required this.onPressed,
    required this.isLoading,
  });

  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: isLoading
          ? SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            )
          : const Icon(Icons.calculate_rounded),
      label: Text(isLoading ? 'Calculando...' : 'Calcular Mayor'),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
      ),
    );
  }
}

/// Botón secundario para limpiar los campos
/// 
/// Responsabilidad: Limpiar todos los campos de entrada
class _ClearButton extends StatelessWidget {
  const _ClearButton({required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.clear_all_rounded),
      label: const Text('Limpiar'),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
      ),
    );
  }
}

/// Mensaje de estado que guía al usuario sobre las acciones disponibles
/// 
/// Responsabilidad: Proporcionar feedback contextual sobre el estado actual
class _ActionStatusMessage extends StatelessWidget {
  const _ActionStatusMessage({
    required this.canCalculate,
    required this.completedFields,
    required this.isLoading,
  });

  final bool canCalculate;
  final int completedFields;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    String message;
    Color? messageColor;
    IconData? messageIcon;

    if (isLoading) {
      message = 'Procesando el cálculo...';
      messageColor = Theme.of(context).colorScheme.primary;
      messageIcon = Icons.hourglass_empty_rounded;
    } else if (canCalculate) {
      message = '¡Listo para calcular! Presiona "Calcular Mayor"';
      messageColor = Theme.of(context).colorScheme.primary;
      messageIcon = Icons.check_circle_outline_rounded;
    } else if (completedFields > 0) {
      final remaining = 3 - completedFields;
      message = 'Faltan $remaining números para calcular';
      messageColor = Theme.of(context).colorScheme.secondary;
      messageIcon = Icons.pending_outlined;
    } else {
      message = 'Ingresa los tres números para comenzar';
      messageColor = Theme.of(context).colorScheme.outline;
      messageIcon = Icons.info_outline_rounded;
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: messageColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: messageColor.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            messageIcon,
            size: 16,
            color: messageColor,
          ),
          const SizedBox(width: 8),

          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: messageColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}