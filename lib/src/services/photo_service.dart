import 'package:api_app/src/config/api_config.dart';
import 'package:api_app/src/models/photo_model.dart';
import 'package:dio/dio.dart';

class PhotoService {
  final Dio _dio = Dio();

  Future<List<PhotoModel>> getPhotos() async {
    final response = await _dio.get(baseUrl);
    final List<dynamic> data = response.data;
    return data
        .map((json) => PhotoModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
