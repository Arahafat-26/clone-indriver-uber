import 'package:flutter/material.dart';
import 'package:flutter_app_uber/src/views/providers/AuthSessionProvider.dart';
import 'package:flutter_app_uber/src/views/widgets/DefaultImageUrl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ProfileInfoPage extends ConsumerWidget {
  const ProfileInfoPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final session = ref.watch(authSessionProvider);

    if(session == null){
      return Scaffold(
        body: CircularProgressIndicator(),
      );
    }
    final user = session.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Perfil de usuario",
          style: TextStyle(
            color: Colors.white
          ),
        ),
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 60),
            alignment: Alignment.center,
            child: ClipOval(
              child: DefaultImageUrl(
                url: user.image,
                width: 150,
                height: 150,
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 30),
            child: Text(
              "${user.name} ${user.lastname}",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold
              ),
            ),
          ),
          Container(
            child: Text(
              user.email,
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic
              ),
            ),
          ),
          Container(
            child: Text(
              user.phone,
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic
              ),
            ),
          ),
          const Spacer(),
          Container(
            margin: EdgeInsets.only(
              left: 30,
              right: 30,
              bottom: 50
            ),
            child: GestureDetector(
              onTap: () {
                context.push('/profile/update');
              },
              child: Card(
                color: Colors.white,
                child: Container(
                  height: 70,
                  alignment: Alignment.center,
                  child: ListTile(
                    title: const Text(
                      "Editar perfil",
                      style: TextStyle(
                        fontSize: 20
                      )
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    leading: const Icon(Icons.edit)
                  ),
                ),
              ),
            ),
          ),
        ]
      )

    );
  }
}