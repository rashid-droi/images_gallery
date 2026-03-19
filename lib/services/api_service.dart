import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/image_item.dart';

class ApiService {
  static const String _baseurl = 'https://picsum.photos/v2/list';

  Future<List<ImageItem>> fetchImages() async{
    try {
      final response = await http.get(Uri.parse(_baseurl));
      if(response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => ImageItem.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load images');
      }
    } catch (e) {
      throw Exception('Network erron: $e');
    }
  }
}