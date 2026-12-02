import 'package:flutter_app_uber/src/data/models/AuthResponse.dart';
import 'package:flutter_riverpod/legacy.dart';

final authSessionProvider = StateProvider<AuthResponse?>((ref) => null);