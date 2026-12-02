import 'package:dio/dio.dart';
import 'package:flutter_app_uber/src/data/models/ApiError.dart';
import 'package:flutter_app_uber/src/data/models/AuthResponse.dart';
import 'package:flutter_app_uber/src/data/providers/AuthRepositoryProvider.dart';
import 'package:flutter_app_uber/src/data/providers/LocalStorageProvider.dart';
import 'package:flutter_app_uber/src/data/repositories/AuthRepository.dart';
import 'package:flutter_app_uber/src/data/storage/LocalStorage.dart';
import 'package:flutter_app_uber/src/data/storage/StorageKeys.dart';
import 'package:flutter_app_uber/src/views/providers/AuthSessionProvider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class LoginState{
  final String email;
  final String password;
  final String? errorMessage;
  final AuthResponse? auth;

  LoginState({
    this.email = '',
    this.password = '',
    this.errorMessage,
    this.auth
  });

  LoginState copyWith({
    String? email,
    String? password,
    String? errorMessage,
    AuthResponse? auth
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      errorMessage: errorMessage,
      auth: auth
    );
  }
}

class LoginNotifier extends StateNotifier <LoginState> {

  final Authrepository repository;
  final LocalStorage storage;
  final Ref ref;

  LoginNotifier(this.repository, this.storage, this.ref) : super(LoginState());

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

    await storage.save(
      key: StorageKeys.auth,
      value: response.toJson()
    );

    ref.read(authSessionProvider.notifier).state = response;

    state = state.copyWith(auth: response);
    print('Responde" ${response.toJson()}');
    }
    on DioException catch(e){
      final error = e.error as ApiError;
      state = state.copyWith(errorMessage: error.message);
    }
  }
}

final loginProvider = StateNotifierProvider<LoginNotifier, LoginState>((ref){
  final repository = ref.read(authRepositoryProvider);
  final storage = ref.read(localStorageProvider);
  return LoginNotifier(repository, storage, ref);
});