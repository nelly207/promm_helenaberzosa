import 'package:flutter/material.dart';

import 'screens.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Proyecto Flutter',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,

        // Colores generales
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFC9D8A5)),

        // Fondo de las pantallas
        scaffoldBackgroundColor: const Color(0xFFF7F8F2),

        // Estilos de texto
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 18, color: Color(0xFF34452F)),
          bodyMedium: TextStyle(fontSize: 16, color: Color(0xFF34452F)),
          titleLarge: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF34452F),
          ),
          titleMedium: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF34452F),
          ),
        ),

        // Tema de los textos del AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFC9D8A5),
          foregroundColor: Color(0xFF34452F),
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF34452F),
          ),
        ),
      ),

      home: const HomeScreen(),

      routes: {
        '/ejercicio1': (context) => const Ejercicio1(),
        '/ejercicio2': (context) => const Ejercicio2(),
        '/ejercicio3': (context) => const Ejercicio3(),
        '/ejercicio4': (context) => const Ejercicio4(),
        '/ejercicio5': (context) => const Ejercicio5(),
        '/ejercicio6': (context) => const Ejercicio6(),
        '/ejercicio7': (context) => const Ejercicio7(),
        '/ejercicio8': (context) => const Ejercicio8(),
        '/ejercicio9': (context) => const Ejercicio9(),
        '/ejercicio10': (context) => const Ejercicio10(),
        '/ejercicio11': (context) => const Ejercicio11(),
        '/ejercicio12': (context) => const Ejercicio12(),
        '/ejercicio13': (context) => const Ejercicio13(),
        '/ejercicio14': (context) => const Ejercicio14(),
        '/ejercicio15': (context) => const Ejercicio15(),
      },
    );
  }
}
