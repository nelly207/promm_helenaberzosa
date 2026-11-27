import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class Ejercicio15 extends StatefulWidget {
  const Ejercicio15({super.key});

  @override
  State<Ejercicio15> createState() => _Ejercicio15State();
}

class _Ejercicio15State extends State<Ejercicio15> {
  int points = 0;

  double positionX = 100;
  double positionY = 100;

  Timer? gameTimer;

  final Random random = Random();

  @override
  void initState() {
    super.initState();
    changePosition();
  }

  void changePosition() {
    gameTimer?.cancel();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final screenSize = MediaQuery.of(context).size;

      setState(() {
        positionX = random.nextDouble() *
            (screenSize.width - 80);

        positionY = random.nextDouble() *
            (screenSize.height - 180);
      });

      gameTimer = Timer(
        const Duration(seconds: 2),
        () {
          if (!mounted) return;

          setState(() {
            points -= 2;
          });

          changePosition();
        },
      );
    });
  }

  void onImageTap() {
    gameTimer?.cancel();

    setState(() {
      points++;
    });

    changePosition();
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 15'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Puntos: $points',
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Positioned(
            left: positionX,
            top: positionY,
            child: GestureDetector(
              onTap: onImageTap,
              child: Image.asset(
                'assets/images/estrella.png',
                width: 70,
                height: 70,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
