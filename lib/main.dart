import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Billetera Cripto',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Forzamos el modo oscuro desde la base para que los colores resalten mejor
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        // ESTA ES LA FORMA INFALIBLE:
        fontFamily: GoogleFonts.outfit().fontFamily,
      ),
      home: const WelcomeScreen(),
    );
  }
}
