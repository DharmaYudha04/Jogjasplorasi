import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimeConverterScreen extends StatefulWidget {
  const TimeConverterScreen({super.key});

  @override
  State<TimeConverterScreen> createState() => _TimeConverterScreenState();
}

class _TimeConverterScreenState extends State<TimeConverterScreen> {
  DateTime baseTime = DateTime.now();

  String _format(DateTime dt) => DateFormat('EEEE, HH:mm').format(dt);

  @override
  Widget build(BuildContext context) {
    final wib = baseTime;
    final wita = baseTime.add(const Duration(hours: 1));
    final wit = baseTime.add(const Duration(hours: 2));
    final london = baseTime.subtract(const Duration(hours: 6));

    return Scaffold(
      appBar: AppBar(title: const Text('Konversi Waktu')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          FilledButton.icon(
            onPressed: () => setState(() => baseTime = DateTime.now()),
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Gunakan Waktu Sekarang'),
          ),
          const SizedBox(height: 16),
          _tile('WIB', _format(wib)),
          _tile('WITA', _format(wita)),
          _tile('WIT', _format(wit)),
          _tile('London', _format(london)),
        ],
      ),
    );
  }

  Widget _tile(String zone, String value) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.access_time_rounded),
        title: Text(zone),
        subtitle: Text(value),
      ),
    );
  }
}
