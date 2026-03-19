import 'package:flutter/material.dart';
import '../models/image_item.dart';
import '../services/api_service.dart';

class ImageListProvider extends ChangeNotifier {
  List<ImageItem> _images = [];
  bool _isLoading = false;
  String? _error;

  List<ImageItem> get images => _images;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final ApiService _apiService = ApiService();

  Future<void> fetchImages() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _images = await _apiService.fetchImages();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}