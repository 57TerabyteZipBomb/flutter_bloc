import 'package:belajar_bloc/bloc/calculator_bloc.dart';
import 'package:belajar_bloc/state/calculator_state.dart';
import 'package:belajar_bloc/event/calclulator_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CalculatorPage extends StatelessWidget {
  CalculatorPage({super.key});

  final TextEditingController input1Controller = TextEditingController();
  final TextEditingController input2Controller = TextEditingController();

  double _parse(TextEditingController c) {
    return double.tryParse(c.text) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CalculatorBloc(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: const Text('BLoC Calculator')),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  /// INPUTS
                  Container(
                    margin: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: input1Controller,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Input 1',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: input2Controller,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Input 2',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          
                  /// BUTTONS
                  Container(
                    margin: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<CalculatorBloc>().add(
                                    AddEvent(
                                      _parse(input1Controller),
                                      _parse(input2Controller),
                                    ),
                                  );
                            },
                            child: const Text("+"),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<CalculatorBloc>().add(
                                    SubtractEvent(
                                      _parse(input1Controller),
                                      _parse(input2Controller),
                                    ),
                                  );
                            },
                            child: const Text("-"),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<CalculatorBloc>().add(
                                    MultiplyEvent(
                                      _parse(input1Controller),
                                      _parse(input2Controller),
                                    ),
                                  );
                            },
                            child: const Text("X"),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<CalculatorBloc>().add(
                                    DivideEvent(
                                      _parse(input1Controller),
                                      _parse(input2Controller),
                                    ),
                                  );
                            },
                            child: const Text("/"),
                          ),
                        ),
                      ],
                    ),
                  ),
          
                  /// RESULT
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(10),
                      child: Center(
                        child: BlocBuilder<CalculatorBloc, CalculatorState>(
                          builder: (context, state) {
                            return Text(
                              "Result: ${state.result}",
                              style: const TextStyle(fontSize: 24),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
          
                  /// RESET
                  Container(
                    margin: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              input1Controller.clear();
                              input2Controller.clear();
                              context.read<CalculatorBloc>().add(ResetEvent());
                            },
                            child: const Text("Reset"),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        }
      ),
    );
  }
}