import 'package:flutter_app_uber/src/data/models/ApiError.dart';
import 'package:flutter_app_uber/src/data/providers/AuthRepositoryProvider.dart';
import 'package:flutter_app_uber/src/data/repositories/AuthRepository.dart';
import 'package:flutter_riverpod/legacy.dart';

class LoginState{
  final String email;
  final String password;
  final String? errorMessage;

  LoginState({
    this.email = '',
    this.password = '',
    this.errorMessage
  });

  LoginState copyWith({
    String? email,
    String? password,
    String? errorMessage,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      errorMessage: errorMessage
    );
  }
}

class LoginNotifier extends StateNotifier <LoginState> {

  final Authrepository repository;

  LoginNotifier(this.repository) : super(LoginState());

  void onEmailChanged(String value) => state = state.copyWith(email: value);

  void onPasswordChanged(String value) => state = state.copyWith(password: value);

  bool get isEmailValid => state.email.contains("@") && state.email.contains(".");
  bool get isPasswordValid => state.password.length >= 6;

  bool get isFormValid =>
  isEmailValid &&
  isPasswordValid;

  Future<void> login() async{
    if(!isFormValid) return;
    state = state.copyWith(errorMessage: null);

    try{
      final response = await repository.login(
        email: state.email, 
        password: state.password
    );
    print('Responde" ${response.toJson()}');
    }
    on ApiError catch(e){
      state = state.copyWith(errorMessage: e.message);
    }
  }
}

final loginProvider = StateNotifierProvider<LoginNotifier, LoginState>((ref){
  final repository = ref.read(authRepositoryProvider);
  return LoginNotifier(repository);
});