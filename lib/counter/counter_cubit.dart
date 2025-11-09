import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int> {
  // Constructor: Get initial state
  CounterCubit(super.initialState);

  // increment
  void increment() => emit(state + 1);

  // decrement
  void decrement() => emit(state - 1);
}