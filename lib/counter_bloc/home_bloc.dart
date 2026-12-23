import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_practices/counter_bloc/home_event.dart';
import 'package:flutter_bloc_practices/counter_bloc/home_state.dart';

class CounterBloc extends Bloc<HomeEvent, CounterState> {
  CounterBloc() : super(InitialState(0)) {
    on<HomeEvent>((event, emit) {
      if (event is Increment) {
        emit(ValueState(state.count += event.inputValue));
      } else if (event is Decrement) {
        emit(ValueState(state.count -= event.inputValue));
      } else {
        emit(ValueState(state.count = event.inputValue));
      }
    });
  }
}
