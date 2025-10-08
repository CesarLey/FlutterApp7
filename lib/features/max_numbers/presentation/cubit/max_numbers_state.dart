import 'package:equatable/equatable.dart';

/// Estados posibles de la funcionalidad "Mayor de 3 Números"
/// 
/// Principios aplicados:
/// - SRP: Solo define los estados posibles
/// - Inmutabilidad: Estados inmutables para predictibilidad
/// - Equatable: Comparación eficiente de estados
abstract class MaxNumbersState extends Equatable {
  const MaxNumbersState();

  @override
  List<Object?> get props => [];
}

/// Estado inicial - La aplicación está lista para recibir datos
class MaxNumbersInitial extends MaxNumbersState {
  const MaxNumbersInitial();
}

/// Estado de carga - Calculando el número mayor
class MaxNumbersLoading extends MaxNumbersState {
  const MaxNumbersLoading();
}

/// Estado con datos - Almacena los números ingresados y el resultado
class MaxNumbersLoaded extends MaxNumbersState {
  const MaxNumbersLoaded({
    this.firstNumber,
    this.secondNumber,
    this.thirdNumber,
    this.maxNumber,
    this.hasValidInput = false,
  });

  final double? firstNumber;
  final double? secondNumber;
  final double? thirdNumber;
  final double? maxNumber;
  final bool hasValidInput;

  /// Método para crear una copia del estado con valores actualizados
  /// Principio de inmutabilidad - no modifica el estado actual
  MaxNumbersLoaded copyWith({
    double? firstNumber,
    double? secondNumber,
    double? thirdNumber,
    double? maxNumber,
    bool? hasValidInput,
  }) {
    return MaxNumbersLoaded(
      firstNumber: firstNumber ?? this.firstNumber,
      secondNumber: secondNumber ?? this.secondNumber,
      thirdNumber: thirdNumber ?? this.thirdNumber,
      maxNumber: maxNumber ?? this.maxNumber,
      hasValidInput: hasValidInput ?? this.hasValidInput,
    );
  }

  /// Verifica si todos los números han sido ingresados
  bool get allNumbersEntered {
    return firstNumber != null && 
           secondNumber != null && 
           thirdNumber != null;
  }

  /// Obtiene una lista de los números ingresados (no nulos)
  List<double> get enteredNumbers {
    final numbers = <double>[];
    if (firstNumber != null) numbers.add(firstNumber!);
    if (secondNumber != null) numbers.add(secondNumber!);
    if (thirdNumber != null) numbers.add(thirdNumber!);
    return numbers;
  }

  @override
  List<Object?> get props => [
        firstNumber,
        secondNumber,
        thirdNumber,
        maxNumber,
        hasValidInput,
      ];
}

/// Estado de error - Algo salió mal durante el cálculo
class MaxNumbersError extends MaxNumbersState {
  const MaxNumbersError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}