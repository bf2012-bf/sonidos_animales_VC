import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void sonido(String animals) async {
  final player = AudioPlayer();
  await player.stop();
  await player.play(AssetSource("sounds/$animals.mp3"));
}

Widget tarjeta(String animal, String animals, Color color, Color colorit) {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12))),
      backgroundColor: color,
      fixedSize: Size(140, 160),
      padding: EdgeInsets.all(1),
      elevation: 0.0,
    ),
    onPressed: () {
      sonido(animals);
    },
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10), // Aquí defines qué tan redondeadas quieres las esquinas (a mayor número, más redondo)
          child: Image.asset(
            "assets/images/$animals.jpg",
            width: 130,
            height: 130,
            fit: BoxFit.cover, // Importante para que la imagen llene el espacio antes de ser recortada
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              animal,
              style: TextStyle(
                color: colorit,
                fontSize: 20.0
              ),
            ),
            Icon(
              Icons.volume_up,
              color: colorit,
            ),
          ],
        ),
      ],
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  // 1. Variable para controlar qué página de sonidos se muestra (0 o 1)
  int paginaActual = 0;

  Widget mostrarPantallaActual() {
    switch (paginaActual) {
      case 0:
        return AnimalSounds1();
      case 1:
        return AnimalSounds2();
      case 2:
        return AnimalSounds3(); // Tu nueva tercera página
      default:
        return AnimalSounds1(); // Por seguridad, vuelve a la primera
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(
        child: Scaffold(
          backgroundColor: const Color.fromARGB(255, 187, 200, 201),
          appBar: AppBar(
            toolbarHeight: 20.0,
            title: Center(
              child: Text(
                "Sonidos de Animales",
                style: TextStyle(color: Colors.white),
              ),
            ),
            backgroundColor: Color.fromARGB(255, 62, 144, 104),
          ),
          body: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Flecha Izquierda: Se bloquea (null) si estamos en la primera página
                IconButton(
                  onPressed: paginaActual == 0
                      ? null
                      : () {
                          setState(() {
                            paginaActual--;
                          });
                        },
                  icon: Icon(
                    Icons.arrow_back_ios,
                    color: paginaActual == 0 ? Colors.grey : Colors.white,
                  ),
                ),

                // 2. Condición dinámica para renderizar la pantalla correcta
                Expanded(
                  child: mostrarPantallaActual()
                ),

                // Flecha Derecha: Se bloquea (null) si estamos en la segunda página
                IconButton(
                  onPressed: paginaActual == 2
                      ? null
                      : () {
                          setState(() {
                            paginaActual++;
                          });
                        },
                  icon: Icon(
                    Icons.arrow_forward_ios,
                    color: paginaActual == 2 ? Colors.grey : Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(const MainApp());
}

class AnimalSounds1 extends StatelessWidget {
  const AnimalSounds1({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            tarjeta("Perro", "dog", Colors.transparent, Colors.black),
            tarjeta("Gato", "cat", Colors.transparent, Colors.black),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            tarjeta("Vaca", "cow", Colors.transparent, Colors.black),
            tarjeta("Caballo", "horse", Colors.transparent, Colors.black),
          ],
        ),
      ],
    );
  }
}

class AnimalSounds2 extends StatelessWidget {
  const AnimalSounds2({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            tarjeta("Oveja", "sheep", Colors.transparent, Colors.black),
            tarjeta("Gallo", "cock", Colors.transparent, Colors.black),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            tarjeta("Pato", "duck", Colors.transparent, Colors.black),
            tarjeta("Cerdo", "pig", Colors.transparent, Colors.black),
          ],
        ),
      ],
    );
  }
}

class AnimalSounds3 extends StatelessWidget {
  const AnimalSounds3({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            tarjeta("León", "lion", Colors.transparent, Colors.black),
          ],
        )
      ],
    );
  }
}