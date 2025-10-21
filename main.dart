import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'home_screen.dart';
import 'profil_screen.dart';
import 'editprofil_screen.dart';
import 'penghitung_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Mobile TRPL 23A1',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),

      // ✅ Halaman pertama aplikasi
      home: const LoginScreen(),

      // ✅ Definisi semua route yang dipakai
      routes: {
        '/home': (context) => const HomeScreen(),
        '/profil': (context) => const ProfilScreen(),
        // ⚠️ Hapus constructor parameter di route, karena route tidak bisa terima argumen langsung
        // Untuk membuka EditProfilScreen, tetap gunakan Navigator.push() manual di ProfilScreen
        '/penghitung': (context) => const PenghitungScreen(),
      },
    );
  }
}
