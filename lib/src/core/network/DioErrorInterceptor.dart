import 'package:dio/dio.dart';
import 'package:flutter_app_uber/src/data/models/ApiError.dart';

class Dioerrorinterceptor extends Interceptor{

  @override
  void onError(DioException err, ErrorInterceptorHandler handler){
    final data = err.response?.data;

    ApiError apiError;

    if(data is Map<String, dynamic>){
      apiError = ApiError.fromJson(data);
    }
    else{
      apiError = ApiError(
        message: data?.toString() ?? "Error de conexion",
        statusCode: err.response?.statusCode ?? 0
      );
    }

    handler.reject(
      err.copyWith(error: apiError)
    );
  }
}