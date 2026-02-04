import 'package:flutter/material.dart';
import 'package:provider_app/api_sarvice/api_sarvices.dart';
import 'package:provider_app/model/model.dart';

class PhotosProvider extends ChangeNotifier {
  bool isLoading = true;
  List<PhotoModel> photos = [];

  PhotosProvider() {
    loadPhotos();
  }

  Future<void> loadPhotos() async {
    try {
      isLoading = true;
      notifyListeners();

      photos = await ApiService.fetchPhotos();
    photos = photos.reversed.toList();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
