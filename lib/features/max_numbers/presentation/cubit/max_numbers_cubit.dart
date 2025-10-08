import 'package:flutter_bloc/flutter_bloc.dart';
import 'max_numbers_state.dart';

/// Cubit para gestionar el estado de la funcionalidad "Mayor de 3 Números"
/// 
/// Principios SOLID aplicados:
/// - SRP: Solo maneja la lógica de estado de esta funcionalidad
/// - OCP: Abierto para extensión (nuevas funcionalidades), cerrado para modificación
/// - DIP: Podría depender de casos de uso (use cases) en el futuro
class MaxNumbersCubit extends Cubit<MaxNumbersState> {
  MaxNumbersCubit() : super(const MaxNumbersInitial());

  /// Actualiza el primer número
  /// 
  /// [value] - String que representa el número ingresado
  void updateFirstNumber(String value) {
    _updateNumber(value, (state, number) {
      return state.copyWith(firstNumber: number);
    });
  }

  /// Actualiza el segundo número
  /// 
  /// [value] - String que representa el número ingresado
  void updateSecondNumber(String value) {
    _updateNumber(value, (state, number) {
      return state.copyWith(secondNumber: number);
    });
  }

  /// Actualiza el tercer número
  /// 
  /// [value] - String que representa el número ingresado
  void updateThirdNumber(String value) {
    _updateNumber(value, (state, number) {
      return state.copyWith(thirdNumber: number);
    });
  }

  /// Método privado para actualizar cualquier número
  /// Principio DRY - No repetir código
  void _updateNumber(
    String value,
    MaxNumbersLoaded Function(MaxNumbersLoaded state, double? number) updateFunction,
  ) {
    try {
      // Convertir a estado cargado si es necesario
      final currentState = _ensureLoadedState();
      
      // Parsear el valor
      final double? number = value.trim().isEmpty ? null : double.parse(value);
      
      // Actualizar el estado
      final newState = updateFunction(currentState, number);
      
      // Emitir el nuevo estado
      emit(newState.copyWith(hasValidInput: _validateInput(newState)));
      
    } catch (e) {
      // Si hay error en el parsing, mantener el estado actual pero sin el número problemático
      final currentState = _ensureLoadedState();
      final newState = updateFunction(currentState, null);
      emit(newState.copyWith(hasValidInput: false));
    }
  }

  /// Calcula el número mayor entre los tres valores
  void calculateMaxNumber() {
    final currentState = state;
    
    // Verificar que estemos en estado cargado
    if (currentState is! MaxNumbersLoaded) {
      emit(const MaxNumbersError('Estado inválido para calcular'));
      return;
    }

    // Verificar que todos los números estén ingresados
    if (!currentState.allNumbersEntered) {
      emit(const MaxNumbersError('Debe ingresar los tres números'));
      return;
    }

    try {
      // Mostrar estado de carga
      emit(const MaxNumbersLoading());

      // Simular un pequeño delay para mostrar el loading
      // En una app real, aquí podría haber lógica más compleja
      Future.delayed(const Duration(milliseconds: 500), () {
        final numbers = [
          currentState.firstNumber!,
          currentState.secondNumber!,
          currentState.thirdNumber!,
        ];

        // Calcular el número mayor
        final maxNumber = numbers.reduce((a, b) => a > b ? a : b);

        // Emitir el resultado
        emit(currentState.copyWith(
          maxNumber: maxNumber,
          hasValidInput: true,
        ));
      });

    } catch (e) {
      emit(MaxNumbersError('Error al calcular: ${e.toString()}'));
    }
  }

  /// Reinicia el estado a inicial
  void reset() {
    emit(const MaxNumbersInitial());
  }

  /// Limpia todos los valores pero mantiene el estado cargado
  void clear() {
    emit(const MaxNumbersLoaded(
      firstNumber: null,
      secondNumber: null,
      thirdNumber: null,
      maxNumber: null,
      hasValidInput: false,
    ));
  }

  /// Asegura que el estado actual sea MaxNumbersLoaded
  /// Si no lo es, retorna un estado inicial cargado
  MaxNumbersLoaded _ensureLoadedState() {
    final currentState = state;
    if (currentState is MaxNumbersLoaded) {
      return currentState;
    }
    return const MaxNumbersLoaded();
  }

  /// Valida si la entrada actual es válida
  /// 
  /// [state] - Estado actual para validar
  /// Retorna true si al menos un número ha sido ingresado correctamente
  bool _validateInput(MaxNumbersLoaded state) {
    return state.enteredNumbers.isNotEmpty;
  }

  /// Obtiene el estado actual como MaxNumbersLoaded
  /// Útil para acceder a los datos desde la UI
  MaxNumbersLoaded? get currentData {
    final currentState = state;
    return currentState is MaxNumbersLoaded ? currentState : null;
  }

  /// Verifica si se puede calcular el resultado
  bool get canCalculate {
    final data = currentData;
    return data?.allNumbersEntered ?? false;
  }

  /// Obtiene el número de campos completados
  int get completedFields {
    final data = currentData;
    return data?.enteredNumbers.length ?? 0;
  }
}