class CalculatorState {
  final double result;

  const CalculatorState({required this.result});

  factory CalculatorState.initial() {
    return const CalculatorState(result: 0);
  }
}