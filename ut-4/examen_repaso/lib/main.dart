import 'package:flutter/material.dart';

void main() {
  runApp(const EmojiApp());
}

class EmojiApp extends StatelessWidget {
  const EmojiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EmojiPage(),
    );
  }
}

class EmojiPage extends StatefulWidget {
  const EmojiPage({super.key});

  @override
  State<StatefulWidget> createState() => EmojiStatePage();
}

class EmojiStatePage extends State<EmojiPage> {
  

  @override
  Widget build(BuildContext context) {
    final model = context.watch<
    return Scaffold(
      appBar: AppBar(title: const Text('Semáforo estático'), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            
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
