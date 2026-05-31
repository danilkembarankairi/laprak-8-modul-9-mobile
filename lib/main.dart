import 'dart:io'; // Dibutuhkan untuk mengakses file sistem (Image.file)
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // Import package image_picker

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Kamera Sederhana',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CameraScreen(),
      debugShowCheckedModeBanner:
          false, // Hilangkan label DEBUG di pojok kanan atas
    );
  }
}

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  final ImagePicker _picker = ImagePicker();
  XFile? _imageFile; // Variabel untuk menyimpan hasil foto

  // Fungsi untuk mengambil foto dari kamera
  Future<void> _ambilFoto() async {
    // Meminta akses kamera
    final XFile? pickedImage = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85, // Kompresi gambar (0-100) agar tidak terlalu berat
    );

    // Jika foto berhasil diambil, update UI
    if (pickedImage != null) {
      setState(() {
        _imageFile = pickedImage;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Kamera'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // AREA 1: Tempat menampilkan foto
            Expanded(
              child: _imageFile == null
                  ? const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.camera_alt_outlined,
                          size: 80,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Belum ada foto',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                      ],
                    )
                  : Image.file(
                      File(_imageFile!.path), // Menampilkan file dari path
                      width: double.infinity,
                      fit: BoxFit.contain,
                    ),
            ),

            const SizedBox(height: 20),

            // AREA 2: Tombol untuk mengambil foto
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: ElevatedButton.icon(
                onPressed: _ambilFoto,
                icon: const Icon(Icons.camera_alt),
                label: const Text('Ambil Foto', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
