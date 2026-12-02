import 'package:flutter_app_uber/src/data/models/User.dart';
import 'package:flutter_app_uber/src/data/providers/AuthRepositoryProvider.dart';
import 'package:flutter_app_uber/src/data/repositories/AuthRepository.dart';
import 'package:flutter_riverpod/legacy.dart';

class RegisterState {
  final String name;
  final String lastname;
  final String email;
  final String phone;
  final String password;
  final String confirmPassword;

  RegisterState({
    this.name = '',
    this.lastname = '',
    this.email = '',
    this.phone = '',
    this.password = '',
    this.confirmPassword = '',
  });

  RegisterState copyWith({
    String? name,
    String? lastname,
    String? email,
    String? phone,
    String? password,
    String? confirmPassword
  }) {
    return RegisterState(
      name: name ?? this.name,
      lastname: lastname ?? this.lastname,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
    );
  }
}

class RegisterNotifier extends StateNotifier<RegisterState> {

  final Authrepository repository;

  RegisterNotifier(this.repository) : super(RegisterState());

  void onNameChanged(String value) => state = state.copyWith(name: value);
  
  void onLastNameChanged(String value) => state = state.copyWith(lastname: value);

  void onEmailChanged(String value) => state = state.copyWith(email: value);

  void onPhoneChanged(String value) => state = state.copyWith(phone: value);
  
  void onPasswordChanged(String value) => state = state.copyWith(password: value);
  
  void onConfirmPasswordChanged(String value) => state = state.copyWith(confirmPassword: value);

  //Validaciones

  bool get isNameValid => state.name.length >= 2;
  bool get isLastNameValid => state.lastname.length >= 2;
  bool get isEmailValid => state.email.contains('@') && state.email.contains('.');
  bool get isPhoneValid => state.phone.length >= 10;
  bool get isPasswordValid => state.password.length >= 6;
  bool get isConfirmPasswordValid => state.password == state.confirmPassword;

  bool get isFormValid =>
    isNameValid &&
    isLastNameValid &&
    isEmailValid &&
    isPhoneValid &&
    isPasswordValid &&
    isConfirmPasswordValid;

  Future<void> register() async {

    if(!isFormValid) return;

    final user = User(
      name: state.name, 
      lastname: state.lastname, 
      email: state.email, 
      phone: state.phone, 
      password: state.password
    );
    final response = await repository.register(user);
    print('RESPONSE: ${response.toJson()}');
  }
}

final registerProvider = StateNotifierProvider<RegisterNotifier, RegisterState>((ref) {
  final respository = ref.read(authRepositoryProvider);
  return RegisterNotifier(respository);
}
);