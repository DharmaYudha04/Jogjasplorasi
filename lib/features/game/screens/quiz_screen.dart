import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final questions = const [
    {
      'question': 'Keraton Yogyakarta dikenal sebagai?',
      'options': ['Pusat budaya Jawa', 'Bandara lama', 'Kawasan pantai', 'Terminal kota'],
      'answer': 0,
    },
    {
      'question': 'Makanan khas Jogja yang dibuat dari nangka muda adalah?',
      'options': ['Bakpia', 'Gudeg', 'Sate Klathak', 'Geplak'],
      'answer': 1,
    },
    {
      'question': 'Legenda yang identik dengan Prambanan adalah?',
      'options': ['Jaka Tarub', 'Roro Jonggrang', 'Ande-Ande Lumut', 'Malin Kundang'],
      'answer': 1,
    },
  ];

  int index = 0;
  int score = 0;

  void _answer(int selected) {
    if (selected == questions[index]['answer']) score++;
    if (index == questions.length - 1) {
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Quiz Selesai'),
          content: Text('Skor kamu: $score dari ${questions.length}.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  index = 0;
                  score = 0;
                });
              },
              child: const Text('Ulangi'),
            ),
          ],
        ),
      );
    } else {
      setState(() => index++);
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = questions[index];
    final options = (q['options'] as List<String>);
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Budaya Jogja')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pertanyaan ${index + 1}/${questions.length}', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.75), borderRadius: BorderRadius.circular(28)),
              child: Text(q['question'] as String, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
            ),
            const SizedBox(height: 18),
            ...List.generate(
              options.length,
              (i) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.tonal(
                    onPressed: () => _answer(i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Text(options[i]),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
