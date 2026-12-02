import 'package:flutter/material.dart';
import 'package:flutter_app_uber/src/views/providers/AuthSessionProvider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RolesPage extends ConsumerWidget {
  const RolesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(authSessionProvider);

    if(session == null){
      return Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final user = session.user;
    final roles = user.roles ?? [];


    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),
             Text(
              "Hola ${user.name}",
              style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold
             ),
             ),
             Text(
              "Selecciona tu Rol",
              style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold
             ),
             ),
             if(roles.isEmpty)
              const Center(
                child: Text(
                  "No tienes roles asignados",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold
                  ),
                )
              )
             else
              Expanded(
                child: ListView.builder(
                  itemCount: roles.length,
                  itemBuilder: (context, index){
                    final role = roles[index];
                    return GestureDetector(
                      onTap: () {
                        context.go(role.route);
                      },
                      child: Card(
                        child: Container(
                          height: 150,
                          alignment: Alignment.center,
                          child: ListTile(
                            title: Text(
                              role.name,
                              style: TextStyle(
                                fontSize: 20
                              )
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios),
                            leading: Image.network(
                              role.image,
                              width: 40,
                              height: 40,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, StackTrace) {
                                return Image.asset(
                                  'assets/img/no_image.jpg',
                                  width: 40,
                                  height: 40,
                                  fit: BoxFit.contain,
                                );
                              },
                            ),
                          )
                        ),
                      ),
                    );
                  }
                  ),
                )
          ],
        ),
      ),      
    );
  }
}