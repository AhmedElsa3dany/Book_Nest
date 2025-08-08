import 'package:dio/dio.dart';

class Apiservices {
  final Dio dio;

  final String baseUrl = 'https://www.googleapis.com/books/v1/';

  Apiservices({required this.dio});

  Future<Map<String, dynamic>> get({required String endpoint}) async {
    Response response = await dio.get("$baseUrl$endpoint");
    return response.data;
  }
}
