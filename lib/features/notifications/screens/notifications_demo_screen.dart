import 'package:flutter/material.dart';

import '../../../core/services/notification_service.dart';

class NotificationsDemoScreen extends StatelessWidget {
  const NotificationsDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifikasi Demo')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Gunakan fitur ini untuk mendemokan notifikasi terkait itinerary, destinasi terdekat, atau event budaya.', style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => NotificationService.instance.showSimpleNotification(
                title: 'Rekomendasi Hari Ini',
                body: 'Kamu sedang dekat kawasan budaya. Coba mampir ke Keraton Yogyakarta.',
              ),
              icon: const Icon(Icons.notifications_active_rounded),
              label: const Text('Tampilkan Notifikasi'),
            ),
          ],
        ),
      ),
    );
  }
}
