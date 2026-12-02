import 'package:flutter/material.dart';
import 'package:flutter_app_uber/src/views/pages/auth/login/LoginProvider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class Loginpage extends ConsumerWidget {
  const Loginpage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    ref.listen<LoginState>(loginProvider, (previous, next){
      if (next.errorMessage != null){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.errorMessage!),
            backgroundColor: Colors.red,
          ),
        );
      }
      if(next.auth != null){
        final user = next.auth!.user;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Bienvenido ${user.name}'),
            backgroundColor: Colors.lightGreen,
          ),
        );
      }
    });

    final notifier = ref.read(loginProvider.notifier);
    final state = ref.watch(loginProvider);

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
                alignment: Alignment.bottomLeft,
                margin: const EdgeInsets.only(top: 70, left: 40),
                child: const Text(
                  "HOLA",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                alignment: Alignment.bottomLeft,
                margin: const EdgeInsets.only(left: 35),
                child: const Text(
                  "¡REGISTRATE!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                height: MediaQuery.of(context).size.height * 0.75,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(50),
                    topLeft: Radius.circular(50),
                  ),
                ),
                padding: const EdgeInsets.only(top: 50, left: 40, right: 40),
                child: Column(
                  children: [
                    TextFormField(
                      onChanged: notifier.onEmailChanged,
                      decoration: InputDecoration(
                        labelText: "Correo Electronico",
                        suffixIcon: const Icon(
                          Icons.mail,
                          color: Colors.blue,
                        ),
                        errorText: state.email.isEmpty 
                        ? null
                        : notifier.isEmailValid
                          ? null
                          : "El email no es valido"
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      onChanged: notifier.onPasswordChanged,
                      decoration: InputDecoration(
                        labelText: "Contraseña",
                        suffixIcon: Icon(
                          Icons.lock,
                          color: Colors.blue,
                        ),
                        errorText: state.password.isEmpty ?
                        null: notifier.isPasswordValid
                          ? null
                          : "La contraseña no es valida"
                      ),
                      obscureText: true,
                    ),
                    Container(
                      alignment: Alignment.centerRight,
                      margin: const EdgeInsets.only(top: 35),
                      child: const Text(
                        "¿Olvidaste tu contraseña?",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 55,
                      margin: const EdgeInsets.only(top: 100),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Colors.blueAccent,
                            Colors.lightBlueAccent,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: FilledButton(
                        onPressed: notifier.isFormValid
                        ? () => notifier.login()
                        : null,
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.transparent,
                        ),
                        child: const Text(
                          "Iniciar Sesion",
                          style: TextStyle(fontSize: 25),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      alignment: Alignment.centerRight,
                      child: const Text(
                        "¿No tienes cuenta?",
                        style: TextStyle(fontSize: 15),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Container(
                      alignment: Alignment.centerRight,
                      margin: const EdgeInsets.only(bottom: 30),
                      child: GestureDetector(
                        onTap: () {
                          context.go('/register');
                        },
                        child: const Text(
                          "Registrate",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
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