import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ErrorHelpExample(),
    );
  }
}

class ErrorHelpExample extends StatefulWidget {
  const ErrorHelpExample({super.key});

  @override
  State createState() => _ErrorHelpExampleState();
}

class _ErrorHelpExampleState extends State {
  String? texto;
  String input = "";
  void isValid() {
    if (input.isEmpty || int.tryParse(input) == null) {
      texto = "debe de ser un numero";
    } else {
      texto = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Heurística 9 – Ayuda con errores')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: "Introduce un numero entero",
                errorText: texto,
              ),
              onChanged: (value) => setState(() {
                input = value;
              }),
            ),
            ElevatedButton(onPressed: isValid, child: Text("Comprobar")),
          ],
        ),
      ),
    );
  }
}
