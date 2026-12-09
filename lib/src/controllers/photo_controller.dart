import 'package:api_app/src/models/photo_model.dart';
import 'package:api_app/src/services/photo_service.dart';
import 'package:get/get.dart';

class PhotoController extends GetxController {
  final PhotoService _photoService = PhotoService();

  final photos = <PhotoModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPhotos();
  }

  Future<void> fetchPhotos() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _photoService.getPhotos();
      photos.assignAll(result);
    } catch (e) {
      errorMessage.value = 'Picture not load';
    } finally {
      isLoading.value = false;
    }
  }
}
