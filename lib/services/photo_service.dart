import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/photo_model.dart';

class PhotoService {
  // Endpoint API tetap sama
  static const String _url = 'https://jsonplaceholder.typicode.com/photos';

  static Future<List<PhotoModel>> getPhotos() async {
    try {
      // Menggunakan http.get untuk menarik data
      final response = await http.get(Uri.parse(_url));

      if (response.statusCode == 200) {
        // decode data menggunakan json.decode dari dart:convert
        List<dynamic> data = json.decode(response.body);
        
        // Mengonversi list JSON menjadi objek PhotoModel menggunakan factory baru
        return data.map((json) => PhotoModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat data foto dari server.');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan koneksi: $e');
    }
  }
}