import 'package:flutter_app_uber/src/core/network/DioProvider.dart';
import 'package:flutter_app_uber/src/data/repositories/AuthRepository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authRepositoryProvider = Provider<Authrepository>((ref) {
  final dio = ref.read(dioProvider);
  return Authrepository(dio);
});