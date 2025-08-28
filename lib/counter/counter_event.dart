part of 'counter_bloc.dart';

class CounterEvent {}

class Increment extends CounterEvent {}

class Decrement extends CounterEvent {}

class Login extends CounterEvent {
  String username, password;

  Login({required this.username, required this.password});
}
