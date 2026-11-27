
import 'package:flutter/material.dart';

class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            child: Text("Menú de navegación"),
          ),

          ListTile(
            title: const Text("Ejercicio 1"),
            onTap: () => navegar(context, '/ejercicio1'),
          ),

          ListTile(
            title: const Text("Ejercicio 2"),
            onTap: () => navegar(context, '/ejercicio2'),
          ),

          ListTile(
            title: const Text("Ejercicio 3"),
            onTap: () => navegar(context, '/ejercicio3'),
          ),

          ListTile(
            title: const Text("Ejercicio 4"),
            onTap: () => navegar(context, '/ejercicio4'),
          ),

          ListTile(
            title: const Text("Ejercicio 5"),
            onTap: () => navegar(context, '/ejercicio5'),
          ),

          ListTile(
            title: const Text("Ejercicio 6"),
            onTap: () => navegar(context, '/ejercicio6'),
          ),

          ListTile(
            title: const Text("Ejercicio 7"),
            onTap: () => navegar(context, '/ejercicio7'),
          ),

          ListTile(
            title: const Text("Ejercicio 8"),
            onTap: () => navegar(context, '/ejercicio8'),
          ),

          ListTile(
            title: const Text("Ejercicio 9"),
            onTap: () => navegar(context, '/ejercicio9'),
          ),

          ListTile(
            title: const Text("Ejercicio 10"),
            onTap: () => navegar(context, '/ejercicio10'),
          ),

          ListTile(
            title: const Text("Ejercicio 11"),
            onTap: () => navegar(context, '/ejercicio11'),
          ),

          ListTile(
            title: const Text("Ejercicio 12"),
            onTap: () => navegar(context, '/ejercicio12'),
          ),
          ListTile(
            title: const Text("Ejercicio 13"),
            onTap: () => navegar(context, '/ejercicio13'),
          ),
          ListTile(
            title: const Text("Ejercicio 14"),
            onTap: () => navegar(context, '/ejercicio14'),
          ),
          ListTile(
            title: const Text("Ejercicio 15"),
            onTap: () => navegar(context, '/ejercicio15'),
          ),
          ListTile(
            title: const Text("Ejercicio 16"),
            onTap: () => navegar(context, '/ejercicio16'),
          ),
        ],
      ),
    );
  }

  void navegar(BuildContext context, String ruta) {
    Navigator.pop(context);
    Navigator.pushNamed(context, ruta);
  }
}
