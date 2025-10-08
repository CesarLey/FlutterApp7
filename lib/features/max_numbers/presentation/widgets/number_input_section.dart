import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/cubit.dart';

/// Sección para la entrada de los tres números
/// 
/// Responsabilidades:
/// - Proporcionar campos de entrada para los tres números
/// - Validar entrada en tiempo real
/// - Mostrar progreso de completado
/// - Comunicarse con el Cubit para actualizar el estado
/// 
/// Principios aplicados:
/// - SRP: Solo maneja la entrada de números
/// - Composition: Usa widgets especializados para cada campo
class NumberInputSection extends StatelessWidget {
  const NumberInputSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MaxNumbersCubit, MaxNumbersState>(
      builder: (context, state) {
        final cubit = context.read<MaxNumbersCubit>();
        
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Título de la sección
                Row(
                  children: [
                    Icon(
                      Icons.input_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Ingresa los números',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Campos de entrada
                const _NumberInputField(
                  label: 'Primer número',
                  hint: 'Ej: 15.5',
                  fieldNumber: 1,
                ),
                
                const SizedBox(height: 16),
                
                const _NumberInputField(
                  label: 'Segundo número',
                  hint: 'Ej: 23.8',
                  fieldNumber: 2,
                ),
                
                const SizedBox(height: 16),
                
                const _NumberInputField(
                  label: 'Tercer número',
                  hint: 'Ej: 19.2',
                  fieldNumber: 3,
                ),
                
                const SizedBox(height: 16),
                
                // Indicador de progreso
                _ProgressIndicator(completedFields: cubit.completedFields),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Widget individual para cada campo de entrada de número
/// 
/// Responsabilidad: Manejar la entrada y validación de un solo número
class _NumberInputField extends StatefulWidget {
  const _NumberInputField({
    required this.label,
    required this.hint,
    required this.fieldNumber,
  });

  final String label;
  final String hint;
  final int fieldNumber; // 1, 2, o 3

  @override
  State<_NumberInputField> createState() => _NumberInputFieldState();
}

class _NumberInputFieldState extends State<_NumberInputField> {
  late final TextEditingController _controller;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() {
      _errorText = _validateInput(value);
    });

    // Actualizar el Cubit según el campo
    final cubit = context.read<MaxNumbersCubit>();
    switch (widget.fieldNumber) {
      case 1:
        cubit.updateFirstNumber(value);
        break;
      case 2:
        cubit.updateSecondNumber(value);
        break;
      case 3:
        cubit.updateThirdNumber(value);
        break;
    }
  }

  String? _validateInput(String value) {
    if (value.trim().isEmpty) {
      return null; // Campo vacío es válido
    }

    try {
      final number = double.parse(value);
      if (number.isInfinite || number.isNaN) {
        return 'Número inválido';
      }
      return null;
    } catch (e) {
      return 'Ingresa un número válido';
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: true,
      ),
      inputFormatters: [
        // Permitir números decimales y negativos
        FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*')),
      ],
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        errorText: _errorText,
        prefixIcon: Icon(
          Icons.numbers_rounded,
          color: _errorText != null 
              ? Theme.of(context).colorScheme.error
              : Theme.of(context).colorScheme.primary,
        ),
        suffixIcon: _controller.text.isNotEmpty
            ? IconButton(
                onPressed: () {
                  _controller.clear();
                  _onChanged('');
                },
                icon: const Icon(Icons.clear_rounded),
              )
            : null,
      ),
      onChanged: _onChanged,
    );
  }
}

/// Indicador de progreso que muestra cuántos campos están completados
/// 
/// Responsabilidad: Proporcionar feedback visual del progreso
class _ProgressIndicator extends StatelessWidget {
  const _ProgressIndicator({required this.completedFields});

  final int completedFields;

  @override
  Widget build(BuildContext context) {
    const totalFields = 3;
    final progress = completedFields / totalFields;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Progreso',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '$completedFields/$totalFields campos',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 8),
        
        // Barra de progreso
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          valueColor: AlwaysStoppedAnimation<Color>(
            Theme.of(context).colorScheme.primary,
          ),
        ),
        
        const SizedBox(height: 4),
        
        // Mensaje de estado
        Text(
          _getProgressMessage(completedFields),
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  String _getProgressMessage(int completed) {
    switch (completed) {
      case 0:
        return 'Comienza ingresando el primer número';
      case 1:
        return 'Excelente, continúa con el segundo número';
      case 2:
        return 'Casi listo, ingresa el último número';
      case 3:
        return '¡Perfecto! Todos los números ingresados';
      default:
        return '';
    }
  }
}