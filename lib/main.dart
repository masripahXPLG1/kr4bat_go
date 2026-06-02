import 'package:flutter/material.dart';
import 'pages/loading_transisi.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // UBAH BAGIAN INI: Arahkan langsung ke Loading
      home: LoadingTransisiPage(),
    );
  }
}
