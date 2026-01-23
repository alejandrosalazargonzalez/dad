import 'package:flutter/material.dart';

void main() {
  runApp(const SemaforoApp());
}

class SemaforoApp extends StatelessWidget {
  const SemaforoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SemaforoPage(),
    );
  }
}

class SemaforoPage extends StatefulWidget {
  const SemaforoPage({super.key});

  @override
  State<StatefulWidget> createState() => _SemaforoPage();
}

class _SemaforoPage extends State<SemaforoPage> {
  int estado = 0;

  void _cambiarLuz() {
    setState(() {
      estado = (estado + 1) % 3;
    });
  }

  String _obtenerTexto() {
    switch (estado) {
      case 0:
        return "¡ALTO!";
      case 1:
        return "PRECAUCIÓN";
      case 2:
        return "ADELANTE";
      default:
        return "";
    }
  }


  MaterialColor? _obtenerColor() {
    switch (estado) {
      case 0:
        return Colors.red;
      case 1:
        return Colors.yellow;
      case 2:
        return Colors.green;
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Semáforo estático'), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Luz(color: Colors.red, encendido: estado == 0),
                  SizedBox(height: 12),
                  Luz(color: Colors.yellow, encendido: estado == 1),
                  SizedBox(height: 12),
                  Luz(color: Colors.green, encendido: estado == 2),
                ],
              ),
            ),
            SizedBox(height: 12),
            Text(_obtenerTexto(), style: TextStyle(color: _obtenerColor(),fontWeight: FontWeight.bold),),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: _cambiarLuz,
              child: Text("cambiar de color"),
            ),
          ],
        ),
      ),
    );
  }
}

class Luz extends StatelessWidget {
  final Color color;
  final bool encendido;
  const Luz({super.key, required this.color, required this.encendido});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 90,
      decoration: encendido
          ? BoxDecoration(shape: BoxShape.circle, color: color)
          : BoxDecoration(shape: BoxShape.circle, color: Colors.grey),
    );
  }
}
