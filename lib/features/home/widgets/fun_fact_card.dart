import 'package:flutter/material.dart';

import '../../../widgets/glass_container.dart';

class FunFactCard extends StatelessWidget {
  const FunFactCard({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(child: Icon(Icons.lightbulb_outline_rounded)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Fun Fact Hari Ini', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(text),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
