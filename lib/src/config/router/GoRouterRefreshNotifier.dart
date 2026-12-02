import 'package:flutter/material.dart';
import 'package:flutter_app_uber/src/data/models/AuthResponse.dart';
import 'package:flutter_app_uber/src/views/providers/AuthSessionProvider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GoRouterRefreshNotifier extends ChangeNotifier{
  GoRouterRefreshNotifier(Ref ref){
    ref.listen<AuthResponse?>(authSessionProvider, (_, __){
      notifyListeners();
    });
  }
}