import 'package:dio/dio.dart';
import 'package:flutter_app_uber/src/data/models/ApiError.dart';
import 'package:flutter_app_uber/src/data/models/AuthResponse.dart';
import 'package:flutter_app_uber/src/data/models/User.dart';

class Authrepository {

  final Dio dio;

  Authrepository(this.dio);

  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
      final response = await dio.post(
        'auth/login',
        data: {
          'email': email,
          'password': password,
        }
      );

      return AuthResponse.fromJson(response.data);
  }

  Future<AuthResponse> register(User user) async {
    final response = await dio.post(
      'auth/register',
      data: user.toJson()
    );
    return AuthResponse.fromJson(response.data);
  }
}