class ApiError {
  final String message;
  final int statusCode;

  ApiError({
    required this.message,
    required this.statusCode,
  });

  factory ApiError.fromJson(Map<String, dynamic> json){
    return ApiError(
      message: json['message'] ?? 'Error desconocido',
      statusCode: json['statusCode'] ?? 500,
    );
  }
}