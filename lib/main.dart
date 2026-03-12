import 'package:flutter/material.dart';
// Import file login_page agar class LoginPage dapat dikenali oleh main.dart
import 'package:kuis_if_d/pages/login_page.dart';

void main() {
  // Fungsi utama yang menjalankan aplikasi Flutter pertama kali
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp adalah widget utama untuk mengatur tema dan navigasi aplikasi
    return MaterialApp(
      // Menghilangkan label 'debug' merah di pojok kanan atas simulator
      debugShowCheckedModeBanner: false,
      
      // Menetapkan halaman LoginPage sebagai tampilan awal saat aplikasi dibuka
      home: LoginPage(), 
    );
  }
}