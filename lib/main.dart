import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/post_provider.dart';
import 'providers/photo_provider.dart';
import 'photos.dart';

void main() {
  // Mengubah inisialisasi kelas utama sesuai nama baru
  runApp(const FotoApp());
}

// Mengubah nama kelas dari MyApp menjadi FotoApp
class FotoApp extends StatelessWidget {
  const FotoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PostProvider()),
        ChangeNotifierProvider(create: (_) => PhotoProvider()),
      ],
      child: MaterialApp(
        // PERUBAHAN 1: Mengubah Judul Aplikasi
        title: 'Aplikasi Galeri Foto',
        
        // PERUBAHAN 2: Mengubah Warna Tema Utama menjadi Teal (Hijau Toska)
        theme: ThemeData(
          primarySwatch: Colors.teal,
          useMaterial3: false, // Menjaga konsistensi komponen lama jika diperlukan
        ),
        
        home: const PhotosScreen(),
      ),
    );
  }
}