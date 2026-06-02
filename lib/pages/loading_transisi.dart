import 'dart:async';
import 'package:flutter/material.dart';
import 'pilih_tingkat_page.dart'; // Pastikan path file ini benar

class LoadingTransisiPage extends StatefulWidget {
  const LoadingTransisiPage({super.key});

  @override
  State<LoadingTransisiPage> createState() => _LoadingTransisiPageState();
}

class _LoadingTransisiPageState extends State<LoadingTransisiPage> {
  @override
  void initState() {
    super.initState();
    // Pindah otomatis setelah 3 detik
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PilihTingkatPage(
            // Mengirim parameter wajib yang diminta oleh PilihTingkatPage
            currentThemeIndex: 0,
            onThemeChanged: (index) {
              // Tambahkan logika perubahan tema di sini jika diperlukan
            },
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Membuat gradasi biru agar senada dengan tema aplikasi
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0055A4), Color(0xFF002244)],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Membuka pilihan kelas...",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),
              const Icon(Icons.groups, size: 120, color: Colors.white),
              const SizedBox(height: 40),
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
              const SizedBox(height: 20),
              const Text(
                "Mohon tunggu sebentar",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
