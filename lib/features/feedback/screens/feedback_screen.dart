import 'package:flutter/material.dart';

import '../../../core/services/auth_service.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final _nameController = TextEditingController();
  final _messageController = TextEditingController();
  double _rating = 4;

  Future<void> _submit() async {
    await AuthService.instance.saveFeedback(
      name: _nameController.text.isEmpty ? 'Anonymous' : _nameController.text,
      message: _messageController.text,
      rating: _rating,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Terima kasih atas saran dan kesannya.')));
    _nameController.clear();
    _messageController.clear();
    setState(() => _rating = 4);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saran & Kesan TPM')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text('Bagikan evaluasi singkat untuk aplikasi dan mata kuliah TPM.', style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 16),
          TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Nama')),
          const SizedBox(height: 12),
          TextField(controller: _messageController, maxLines: 5, decoration: const InputDecoration(labelText: 'Saran & Kesan')),
          const SizedBox(height: 12),
          Text('Rating: ${_rating.toStringAsFixed(0)}/5'),
          Slider(value: _rating, min: 1, max: 5, divisions: 4, onChanged: (value) => setState(() => _rating = value)),
          const SizedBox(height: 16),
          FilledButton(onPressed: _submit, child: const Padding(padding: EdgeInsets.symmetric(vertical: 14), child: Text('Kirim'))),
        ],
      ),
    );
  }
}
