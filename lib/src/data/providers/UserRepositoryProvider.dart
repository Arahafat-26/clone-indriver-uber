import 'package:flutter_app_uber/src/core/network/DioProvider.dart';
import 'package:flutter_app_uber/src/data/repositories/UserRepository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final dio = ref.read(dioProvider);
  return UserRepository(dio);
});