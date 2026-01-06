import 'package:belajar_bloc/event/calclulator_event.dart';
import 'package:belajar_bloc/state/calculator_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState> {
  CalculatorBloc() : super(CalculatorState.initial()) {
    on<AddEvent>((event, emit) {
      emit(CalculatorState(result: event.a + event.b));
    });

    on<SubtractEvent>((event, emit) {
      emit(CalculatorState(result: event.a - event.b));
    });

    on<MultiplyEvent>((event, emit) {
      emit(CalculatorState(result: event.a * event.b));
    });

    on<DivideEvent>((event, emit) {
      if (event.b == 0) {
        emit(const CalculatorState(result: 0));
      } else {
        emit(CalculatorState(result: event.a / event.b));
      }
    });

    on<ResetEvent>((event, emit) {
      emit(CalculatorState.initial());
    });
  }
}