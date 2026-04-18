import 'package:flutter/material.dart';

import '../../../core/services/api_service.dart';

class CurrencyConverterScreen extends StatefulWidget {
  const CurrencyConverterScreen({super.key});

  @override
  State<CurrencyConverterScreen> createState() => _CurrencyConverterScreenState();
}

class _CurrencyConverterScreenState extends State<CurrencyConverterScreen> {
  final _controller = TextEditingController(text: '100000');
  String from = 'IDR';
  String to = 'USD';
  Map<String, double> rates = {'IDR': 1, 'USD': 0.000061, 'EUR': 0.000056};
  double result = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    rates = await ApiService.instance.getRates();
    _convert();
  }

  void _convert() {
    final input = double.tryParse(_controller.text) ?? 0;
    final inIdr = from == 'IDR' ? input : input / (rates[from] ?? 1);
    final output = to == 'IDR' ? inIdr : inIdr * (rates[to] ?? 1);
    setState(() => result = output);
  }

  @override
  Widget build(BuildContext context) {
    const currencies = ['IDR', 'USD', 'EUR'];
    return Scaffold(
      appBar: AppBar(title: const Text('Konversi Mata Uang')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          TextField(controller: _controller, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Nominal'), onChanged: (_) => _convert()),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: DropdownButtonFormField(value: from, items: currencies.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() { from = v!; _convert(); }))),
              const SizedBox(width: 12),
              Expanded(child: DropdownButtonFormField(value: to, items: currencies.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() { to = v!; _convert(); }))),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.7), borderRadius: BorderRadius.circular(24)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Hasil Konversi'),
                const SizedBox(height: 10),
                Text(result.toStringAsFixed(to == 'IDR' ? 0 : 2), style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
                Text(to),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
