import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

final dioProvider = Provider<Dio>((ref){
  return Dio(
    BaseOptions(
      baseUrl: "http://192.168.68.101:3000/",
      headers: { 'Content-Type': 'application/json' }
    )
  );
});