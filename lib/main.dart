import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hola Mundo en Flutter',
      home: Scaffold(
        appBar: AppBar(title: const Text('Mi primera app en Flutter')),
        body: const Center(
          child: Text(
            '¡Hola Mundo!',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ),
        bottomNavigationBar: const Padding(
          padding: EdgeInsets.all(16.0),
          child: MyButton(), // nuestro botón personalizado
        ),
      ),
    );
  }
}

class MyButton extends StatefulWidget {
  const MyButton({super.key});

  @override
  State<MyButton> createState() => _MyButtonState();
}

class _MyButtonState extends State<MyButton> {
  List<String> mensajes = [];

  void mostrarMensajes() {
    setState(() {
      mensajes = List.filled(10, "¡Hola Mundo!"); // genera 10 "Hola Mundo"
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min, // ocupa solo lo necesario
      children: [
        ElevatedButton(
          onPressed: mostrarMensajes,
          child: const Text("Mostrar 10 veces"),
        ),
        const SizedBox(height: 10),
        ...mensajes.map((m) => Text(m, style: const TextStyle(fontSize: 20))),
      ],
    );
  }
}
