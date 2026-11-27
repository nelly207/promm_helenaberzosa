import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class Ejercicio14 extends StatefulWidget {
  const Ejercicio14({super.key});

  @override
  State<Ejercicio14> createState() => _Ejercicio14State();
}

class _Ejercicio14State extends State<Ejercicio14> {
  int points = 0;

  late String randomName;
  late Color randomColor;

  Timer? gameTimer;

  var colorNames = ['azul', 'verde', 'naranja'];

  var colorHex = [
    const Color(0xFF0000FF),
    const Color(0xFF00FF00),
    const Color(0xFFFF914D),
  ];

  @override
  void initState() {
    super.initState();

    getRandomColor();
    getRandomName();

    timer();
  }

  void timer() {
    gameTimer = Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        setState(() {
          getRandomColor();
          getRandomName();
        });
      },
    );
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            'Puntos: $points',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 30,
            ),
          ),

          Center(
            child: GestureDetector(
              onTap: () {
                onGiftTap(randomName, randomColor);
              },
              child: Column(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    color: randomColor,
                  ),

                  Text(
                    randomName,
                    style: TextStyle(
                      color: randomColor,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void getRandomColor() {
    Random random = Random();
    int randomNumber = random.nextInt(colorHex.length);

    randomColor = colorHex[randomNumber];
  }

  void getRandomName() {
    Random random = Random();
    int randomNumber = random.nextInt(colorNames.length);

    randomName = colorNames[randomNumber];
  }

  String hexToStringConverter(Color hexColor) {
    if (hexColor == const Color(0xFF0000FF)) {
      return 'azul';
    } else if (hexColor == const Color(0xFF00FF00)) {
      return 'verde';
    } else {
      return 'naranja';
    }
  }

  void onGiftTap(String name, Color color) {
    var colorToString = hexToStringConverter(color);

    setState(() {
      if (name == colorToString) {
        points++;
      } else {
        points--;
      }
    });
  }
}
