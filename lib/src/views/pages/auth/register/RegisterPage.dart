import 'package:flutter/material.dart';
import 'package:flutter_app_uber/src/views/pages/auth/register/RegisterProvider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegisterPage extends ConsumerWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final notifier = ref.read(registerProvider.notifier);
    final state = ref.watch(registerProvider);

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.lightBlueAccent,
                Color.fromARGB(255, 12, 53, 122),
              ],
            ),
          ),
          child: Column(
            children: [
              Container(
                alignment: Alignment.centerLeft,
                margin: const EdgeInsets.only(top: 70, left: 40),
                child: const Text(
                  "Crea tu",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                alignment: Alignment.centerLeft,
                margin: const EdgeInsets.only(left: 40),
                child: const Text(
                  "Cuenta",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                height: MediaQuery.of(context).size.height * 0.77,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                  ),
                ),
                padding: const EdgeInsets.only(top: 50, left: 40, right: 40),
                child: Column(
                  children: [
                    TextFormField(
                      onChanged: notifier.onNameChanged,
                      decoration: InputDecoration(
                        labelText: "Nombre",
                        suffixIcon: Icon(
                          Icons.person,
                          color: Colors.blue,
                        ),
                        errorText: state.name.isEmpty
                        ? null
                        : notifier.isNameValid
                          ? null
                          :"Ingresa el nombre"
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      onChanged: notifier.onLastNameChanged,
                      decoration: InputDecoration(
                        labelText: "Apellido",
                        suffixIcon: Icon(
                          Icons.person,
                          color: Colors.blue,
                        ),
                        errorText: state.lastname.isEmpty
                        ? null
                        : notifier.isLastNameValid
                          ? null
                          :"Ingresa el apellido"
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      onChanged: (value){
                        ref.read(registerProvider.notifier).onEmailChanged(value);
                      },
                      decoration: InputDecoration(
                        labelText: "Correo",
                        suffixIcon: Icon(
                          Icons.email,
                          color: Colors.blue,
                        ),
                        errorText: state.email.isEmpty
                        ? null
                        : notifier.isEmailValid
                          ? null
                          :"Correo invalido"
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      onChanged: notifier.onPhoneChanged,
                      decoration: InputDecoration(
                        labelText: "Telefono",
                        suffixIcon: Icon(
                          Icons.phone,
                          color: Colors.blue,
                        ),
                        errorText: state.phone.isEmpty
                        ? null
                        : notifier.isPhoneValid
                          ? null
                          :"Telefono invalido"
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      obscureText: true,
                      onChanged: notifier.onPasswordChanged,
                      decoration: InputDecoration(
                        labelText: "Contraseña",
                        suffixIcon: Icon(
                          Icons.lock,
                          color: Colors.blue,
                        ),
                        errorText: state.password.isEmpty
                        ? null
                        : notifier.isPasswordValid
                          ? null
                          :"Contraseña invalida"
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      obscureText: true,
                      onChanged: notifier.onConfirmPasswordChanged,
                      decoration: InputDecoration(
                        labelText: "Confirmar Contraseña",
                        suffixIcon: Icon(
                          Icons.lock_outline,
                          color: Colors.blue,
                        ),
                        errorText: state.confirmPassword.isEmpty
                        ? null
                        : notifier.isConfirmPasswordValid
                          ? null
                          :"Las contraseñas no coninciden"
                      ),
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 50,
                      margin: const EdgeInsets.only(top: 50),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Colors.blueAccent,
                            Colors.lightBlueAccent,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: FilledButton(
                        onPressed: () {
                          ref.read(registerProvider.notifier).register();
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.transparent,
                        ),
                        child: const Text(
                          "REGISTRARSE",
                          style: TextStyle(fontSize: 28),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      alignment: Alignment.centerRight,
                      child: const Text(
                        "¿Ya tienes cuenta?",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerRight,
                      margin: const EdgeInsets.only(bottom: 30),
                      child: const Text(
                        "Inicia Aqui",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}