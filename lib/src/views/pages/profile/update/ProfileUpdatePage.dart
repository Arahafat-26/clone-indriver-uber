import 'package:flutter/material.dart';
import 'package:flutter_app_uber/src/views/pages/profile/update/ProfileUpdateProvider.dart';
import 'package:flutter_app_uber/src/views/providers/AuthSessionProvider.dart';
import 'package:flutter_app_uber/src/views/utils/ShowImageOptions.dart';
import 'package:flutter_app_uber/src/views/widgets/DefaultButtonGradient.dart';
import 'package:flutter_app_uber/src/views/widgets/DefaultImageUrl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileUpdatePage extends ConsumerStatefulWidget {
  const ProfileUpdatePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ProfileUpdatePageState();
}

class _ProfileUpdatePageState extends ConsumerState<ProfileUpdatePage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final session = ref.read(authSessionProvider);
      if (session != null) {
        ref.read(profileUpdateProvider.notifier).initFromUser(session.user);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<ProfileUpdateState>(profileUpdateProvider, (previous, next){
      if (next.errorMessage != null){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.errorMessage!),
            backgroundColor: Colors.red,
          ),
        );
      }
      if(next.success){
        ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Informacion Actualizada'),
          backgroundColor: Colors.lightGreen,
        ),
       );
      }
    });

    final session = ref.watch(authSessionProvider);
    final state = ref.watch(profileUpdateProvider);
    final notifier = ref.read(profileUpdateProvider.notifier);

    if (session == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final user = session.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Editar perfil",
          style: TextStyle(color: Colors.white),
        ),
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 60),
            alignment: Alignment.center,
            child: GestureDetector(
              onTap: () => showImageOptions(context, notifier),
              child: ClipOval(
                child: state.image != null
                    ? Image.file(
                        state.image!,
                        width: 150,
                        height: 150,
                        fit: BoxFit.cover,
                      )
                    : DefaultImageUrl(
                        url: user.image,
                        width: 150,
                        height: 150,
                      ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(left: 30, right: 30),
            child: TextFormField(
              initialValue: user.name,
              onChanged: notifier.onNameChanged,
              decoration: const InputDecoration(
                labelText: "Nombre",
                suffixIcon: Icon(Icons.person),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(left: 30, right: 30, top: 15),
            child: TextFormField(
              initialValue: user.lastname,
              onChanged: notifier.onLastNameChanged,
              decoration: const InputDecoration(
                labelText: "Apellido",
                suffixIcon: Icon(Icons.person_outline),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(left: 30, right: 30, top: 15),
            child: TextFormField(
              initialValue: user.phone,
              onChanged: notifier.onPhoneChanged,
              decoration: const InputDecoration(
                labelText: "Telefono",
                suffixIcon: Icon(Icons.phone),
              ),
            ),
          ),
          const Spacer(),
          DefaulButtonGradient(
            width: MediaQuery.of(context).size.width * 0.8,
            onPressed: () {
              notifier.update();
            },
            text: "Actualizar Usuario",
          ),
          const SizedBox(height: 60),
        ],
      ),
    );
  }
}