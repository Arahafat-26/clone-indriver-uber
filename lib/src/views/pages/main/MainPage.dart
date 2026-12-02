import 'package:flutter/material.dart';
import 'package:flutter_app_uber/src/data/providers/LocalStorageProvider.dart';
import 'package:flutter_app_uber/src/data/storage/StorageKeys.dart';
import 'package:flutter_app_uber/src/views/providers/AuthSessionProvider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MainPage extends ConsumerWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu"),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.lightBlueAccent,
                    Color.fromARGB(255, 12, 53, 122),
                  ],
                ),
              ),
              child: Text(
                "MENU",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Cerrar Sesion"),
              onTap: () async {
                final storage = ref.read(localStorageProvider);
                await storage.remove(StorageKeys.auth);
                ref.read(authSessionProvider.notifier).state = null;
                Navigator.pop(context);
                context.go('/');
              },
            ),
          ],
        ),
      ),
      body: Center(child: Text("Contenido principal"),
      ),
    );
  }
}