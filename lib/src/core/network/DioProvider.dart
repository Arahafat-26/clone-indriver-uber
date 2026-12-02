import 'package:flutter_app_uber/src/core/network/DioErrorInterceptor.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

final dioProvider = Provider<Dio>((ref){
  final dio = Dio(
    BaseOptions(
      baseUrl: "http://192.168.68.101:3000/",
      headers: { 'Content-Type': 'application/json' }
    )
  );

  dio.interceptors.add(Dioerrorinterceptor());

  return dio;
});