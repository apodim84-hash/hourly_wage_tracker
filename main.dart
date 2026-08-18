import 'package:flutter/material.dart';
import 'dart:async';

void main() => runApp(const ShiftTrackerApp());

class ShiftTrackerApp extends StatelessWidget {
  const ShiftTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ShiftTrackerHome(),
    );
  }
}

class ShiftTrackerHome extends StatefulWidget {
  const ShiftTrackerHome({super.key});

  @override
  State<ShiftTrackerHome> createState() => _ShiftTrackerHomeState();
}

class _ShiftTrackerHomeState extends State<ShiftTrackerHome> {
  final TextEditingController _wageController = TextEditingController();
  Timer? _timer;
  int _hoursPassed = 0;
  bool _isWorking = false;

  void _startShift() {
    double wage = double.tryParse(_wageController.text) ?? 0.0;
    if (wage <= 0) return;

    setState(() {
      _isWorking = true;
      _hoursPassed = 0;
    });

    _timer = Timer.periodic(const Duration(hours: 1), (timer) {
      setState(() {
        _hoursPassed++;
      });

      double currentEarnings = _hoursPassed * wage;
      _showNotification("Έχεις βγάλει $currentEarnings€ ($hoursPassed/8 ώρες)");

      if (_hoursPassed >= 8) {
        timer.cancel();
        setState(() => _isWorking = false);
      }
    });
  }

  void _showNotification(String message) {
    // Εδώ συνδέεται το πακέτο flutter_local_notifications για να εμφανίζεται η ειδοποίηση
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Υπολογιστής Μεροκάματου')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _wageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Ωρομίσθιο (€)'),
              enabled: !_isWorking,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isWorking ? null : _startShift,
              child: Text(_isWorking ? 'Η βάρδια ξεκίνησε...' : 'Έναρξη 8ώρου'),
            ),
          ],
        ),
      ),
    );
  }
}
