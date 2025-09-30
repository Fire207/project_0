import 'package:flutter/material.dart'; // Importiert die Flutter Standerd-Design-Bibliothek
import 'package:shared_preferences/shared_preferences.dart'; // Bibliothek für Speicher-Komponente


class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

// In dieser Klasse wird die Logik des Counters deklariert
class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  // Lädt den gespeicherten Zählerwert beim Start der Seite
  @override
  void initState() {
    super.initState();
    _loadCounter();
  }

  // Funktion zum Laden des gespeicherten Zählers
  void _loadCounter() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = prefs.getInt('saved_counter') ?? 0; // 0 als Standardwert
    });
  }

  // Funktion zum Speichern des aktuellen Zählers
  void _saveCounter() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('saved_counter', _counter);
  }

  // Stellt sicher, dass der Zähler addiert
  void _incrementCounter() {
    setState(() {
      _counter++; // Addiert
    });
  }

  // Stellt sicher, dass der Zähler subtrahiert
  void _decrementCounter() {
    setState(() {
      _counter--; // Subtrahiert
    });
  }

  // Setzt den Zähler zurück
  void _resetCounter() {
    setState(() {
      _counter = 0; // Standardwert
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 25, 108, 203), // Hintergrundfarbe des Programms
      
      // AppBar mit Menü-Knopf (Drawer-Button öffnet sich automatisch)
      appBar: AppBar(
        title: const Text("Counter App"),
        backgroundColor: const Color.fromARGB(255, 48, 150, 245),
      ),
      // Drawer einbinden
      drawer: const NavigationDrawer(),
      // Körper, wo die ganzen Elementen hineingehören
      body: Center(
        // Kindelement, welches die Unterelemente (z.B. Buttons) darstellen
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Position des Elemnts (in diesem Fall mittig)
          children: [
            // Text, wo der aktuelle Zähler angezeigt wird
            const Text(
              "Counter App",
              style: TextStyle(color: Colors.white, fontSize: 32), // Stil des Texts "Counter App"
            ),
            // Gesetzte String-Variable, welches die grosse Zahl zeigt
            Text(
              _counter.toString(),
              style: const TextStyle(color: Colors.white, fontSize: 240), // Stil des Zähler-Zahls
            ),
            // Anordnung der Buttons, damit sie in einer Reihe aufgestellt werden
            Row(
              // 'mainAxisAlignment' kontrolliert die Anordnung der Widgets (also die Buttons), welches auf der Hauptachse liegen (z.B. horizontaler Reihenfolge)
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              // Kindelement (Unterlement)
              children: [
                // Button-Element für resetCounter
                ElevatedButton(
                  onPressed: () {
                    _resetCounter();
                  },
                  child: const Icon(Icons.restore),
                ),
                // Button-Element für incrementCounter, welches aufzählt
                ElevatedButton(
                  onPressed: () {
                    _incrementCounter();
                  },
                  child: const Icon(Icons.add),
                ),
                // Button-Element für decrementCounter, welches runterzählt
                ElevatedButton(
                  onPressed: () {
                    _decrementCounter();
                  },
                // Kindelement (Unterlement)
                  child: const Icon(Icons.remove),
                // onPressed bedeutet, wenn der Button gedrückt wird
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Navigation Drawer, welcher das Menü darstellt
class NavigationDrawer extends StatelessWidget {
  const NavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) => Drawer(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Kopfbereich des Drawers
              SizedBox(
                height: 50, // Hier kann die gewünschte Höhe eingestellt werden
                child: DrawerHeader(
                  padding: EdgeInsets.zero,
                  margin: EdgeInsets.zero,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.menu, size: 32, color: Color.fromARGB(255, 45, 44, 44)),
                      SizedBox(height: 2.5),
                      Text(
                        "Menü",
                        style: TextStyle(color: Color.fromARGB(255, 45, 44, 44), fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
              // Menü-Punkte 
              ListTile(
                leading: const Icon(Icons.save),
                title: const Text("Zähler speichern"),
                onTap: () {
                  Navigator.pop(context); // Drawer schließen
                  // Den Zähler speichern
                  final state = context.findAncestorStateOfType<_CounterPageState>();
                  state?._saveCounter();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Zähler gespeichert!")),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.list),
                title: const Text("Gespeicherte Zähler"),
                onTap: () {
                  Navigator.pop(context);
                  // Den gespeicherten Zähler laden
                  final state = context.findAncestorStateOfType<_CounterPageState>();
                  state?._loadCounter();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Gespeicherte Liste geöffnet")),
                  );
                },
              ),
            ],
          ),
        ),
      );
    }
