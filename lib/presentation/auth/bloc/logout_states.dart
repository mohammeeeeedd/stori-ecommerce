abstract class LogoutStates {}

class Logoutinitial extends LogoutStates {}

class LogoutInitial extends LogoutStates {}

class LogoutLoading extends LogoutStates {}

class LogoutSuccess extends LogoutStates {}

class LogoutError extends LogoutStates {
  final String message;
  LogoutError({required this.message});
}
