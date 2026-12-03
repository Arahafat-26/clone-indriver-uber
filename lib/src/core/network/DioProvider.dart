import 'package:flutter_app_uber/src/core/network/DioErrorInterceptor.dart';
import 'package:flutter_app_uber/src/views/providers/AuthSessionProvider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

final dioProvider = Provider<Dio>((ref){
  final dio = Dio(
    BaseOptions(
      baseUrl: "http://192.168.68.101:3000/",
      headers: { 'Accept': 'application/json' }
    )
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler){
        final session = ref.read(authSessionProvider);

        if (session != null){
          options.headers['Authorization'] = session.token;
        }

        return handler.next(options);
      }
    )
  );

  dio.interceptors.add(Dioerrorinterceptor());

  return dio;
});