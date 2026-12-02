import 'package:flutter/material.dart';
import 'package:flutter_app_uber/src/config/router/AppRouter.dart';
import 'package:flutter_app_uber/src/core/di/ProviderContainer.dart';
import 'package:flutter_app_uber/src/data/models/AuthResponse.dart';
import 'package:flutter_app_uber/src/data/providers/LocalStorageProvider.dart';
import 'package:flutter_app_uber/src/data/storage/StorageKeys.dart';
import 'package:flutter_app_uber/src/views/providers/AuthSessionProvider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  
  final localStorage = container.read(localStorageProvider);

  final session = await localStorage.read<AuthResponse>(
    key: StorageKeys.auth,
    fromJson: AuthResponse.fromJson
  );

  if(session != null){
    container.read(authSessionProvider.notifier).state = session;
  }

  runApp(
     UncontrolledProviderScope(
      container: container,
      child: const MainApp()
    )
  );
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final router = ref.watch(goRouterProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme:ThemeData(
        useMaterial3: true
      ) ,
      routerConfig: router,
    );
  }
}
