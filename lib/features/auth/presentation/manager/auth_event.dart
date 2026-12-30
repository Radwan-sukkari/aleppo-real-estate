part of 'auth_bloc.dart';

abstract class AuthEvent {}

class OnPressedContinueEvent extends AuthEvent{
  final AuthParams authParams;
  OnPressedContinueEvent({required this.authParams});
}
