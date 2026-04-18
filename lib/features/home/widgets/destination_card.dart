import 'package:flutter/material.dart';

import '../../../core/utils/formatters.dart';
import '../../../data/models/destination.dart';
import '../../../widgets/animated_pressable.dart';
import '../../../widgets/glass_container.dart';

class DestinationCard extends StatelessWidget {
  const DestinationCard({super.key, required this.destination, required this.onTap, this.onDoubleTap});

  final Destination destination;
  final VoidCallback onTap;
  final VoidCallback? onDoubleTap;

  @override
  Widget build(BuildContext context) {
    final heroTag = 'destination-${destination.id}';
    return AnimatedPressable(
      onTap: onTap,
      onDoubleTap: onDoubleTap,
      borderRadius: 28,
      child: SizedBox(
        width: 272,
        child: GlassContainer(
          borderRadius: 28,
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: heroTag,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    destination.imageUrl,
                    height: 148,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(height: 148, color: Colors.black12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(destination.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(destination.locationLabel, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.black54)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppFormatters.rupiah(destination.ticketPrice), style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
                  Row(children: [const Icon(Icons.star_rounded, size: 18, color: Colors.orange), Text(destination.rating.toString())]),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
