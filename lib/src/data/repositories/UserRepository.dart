import 'dart:ffi';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_app_uber/src/data/models/User.dart';

class UserRepository{

  final Dio dio;

  UserRepository(this.dio);

  Future<User> update({
    required int id,
    required String name,
    required String lastname,
    required String phone,
    File? image 

}) async {
  final formData = FormData.fromMap({
    'name': name,
    'lastname': lastname,
    'phone': phone,
    if (image != null)
      'file': await MultipartFile.fromFile(
        image.path,
        filename: image.path.split('/').last
      )
  });

  final response = await dio.put(
    'users/upload/${id}',
    data: formData
  );

  return User.fromJson(response.data);
}
}