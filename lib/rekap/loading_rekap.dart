import 'package:flutter/material.dart';
import 'rekap_keterlambatan_page.dart'; // Pastikan import ke file rekap Anda

class LoadingRekapPage extends StatefulWidget {
  const LoadingRekapPage({super.key});

  @override
  State<LoadingRekapPage> createState() => _LoadingRekapPageState();
}

class _LoadingRekapPageState extends State<LoadingRekapPage> {
  @override
  void initState() {
    super.initState();
    // Proses menunggu 3 detik
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const RekapKeterlambatanPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF162A5A),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(height: 20),
            Text(
              "Membuka rekap...",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            SizedBox(height: 10),
            Text(
              "Mohon tunggu sebentar",
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
