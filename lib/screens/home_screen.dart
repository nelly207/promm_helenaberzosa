import 'package:flutter/material.dart';
import 'menu_lateral.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text('Actividades de Flutter'),
        ),
      ),

      drawer: const MenuLateral(),

      body: const Center(
        child: Text('Helena Berzosa García'),
      ),
    );
  }
}
