import 'package:flutter/material.dart'; // Importiert die Flutter Standerd-Design-Bibliothek
import 'counter_page.dart'; // Referenz zum counter_page.dart-Skript, welches die Logik des Programms übernimmt

// Diese Main-Funktion sorgt dafür, dass die App gestartet wird
void main() {
  runApp(const MyApp());
} 

// Klasse für StatelessWidget, wo das Design für das Programm definiert wird
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterPage(),
    );
  }
}