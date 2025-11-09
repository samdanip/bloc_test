// Responsobile for providing CounterCubit to CounterView (UI) using BlocProvider

import 'package:bloc_test/counter/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_view.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(0),
      child: BlocListener<CounterCubit, int>(
        listener: (context, state) {
          if (state == 10) {
            showDialog(
              context: context,
              builder: (context) =>
                  const AlertDialog(content: Text("Reached 10")),
            );
          }
        },
        child: const CounterView(),
      ),
    );
  }
}
