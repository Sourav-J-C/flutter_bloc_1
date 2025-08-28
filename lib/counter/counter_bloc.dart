import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterInitial(count: 0)) {
    on<Increment>((event, emit) {
      var newCount = state.count;
      newCount++;
      emit(CounterState(count: newCount));
    });
    on<Decrement>((event, emit) {
      var newCount = state.count;
      newCount--;
      emit(CounterState(count: newCount));
    });
  }
}
