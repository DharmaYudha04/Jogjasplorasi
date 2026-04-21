import 'package:flutter/material.dart';
import 'package:map_launcher/map_launcher.dart';

import '../../../core/services/favorites_service.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/destination.dart';
import '../../../widgets/glass_container.dart';
import '../../../widgets/premium_controls.dart';
import '../../../widgets/section_header.dart';

class DestinationDetailScreen extends StatefulWidget {
  const DestinationDetailScreen({super.key, required this.destination});

  final Destination destination;

  @override
  State<DestinationDetailScreen> createState() => _DestinationDetailScreenState();
}

class _DestinationDetailScreenState extends State<DestinationDetailScreen> {
  late bool isFavorite;

  @override
  void initState() {
    super.initState();
    isFavorite = FavoritesService.instance.isFavorite(widget.destination.id);
  }

  Future<void> _toggleFavorite() async {
    await FavoritesService.instance.toggleFavorite(widget.destination.id);
    setState(() => isFavorite = FavoritesService.instance.isFavorite(widget.destination.id));
  }

  Future<void> _openMap() async {
    final available = await MapLauncher.isMapAvailable(MapType.google);
    if (available == true) {
      await MapLauncher.showMarker(
        mapType: MapType.google,
        coords: Coords(widget.destination.latitude, widget.destination.longitude),
        title: widget.destination.name,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.destination;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'destination-${d.id}',
                    child: Image.network(d.imageUrl, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: Colors.black12)),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Colors.black.withOpacity(0.6), Colors.transparent]),
                    ),
                  ),
                ],
              ),
              title: Text(d.name),
            ),
            actions: [
              IconButton(onPressed: _toggleFavorite, icon: Icon(isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded)),
            ],
          ),
          SliverToBoxAdapter(
              child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      PremiumIconPill(icon: Icons.category_rounded, label: d.category),
                      const SizedBox(width: 8),
                      PremiumIconPill(icon: Icons.star_rounded, label: '${d.rating}'),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(d.description, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: AppSpacing.md),
                  GlassContainer(
                    borderRadius: 28,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(title: 'Tahukah Kamu?'),
                        const SizedBox(height: 8),
                        Text(d.funFact),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _detailRow(Icons.location_on_rounded, d.locationLabel),
                  _detailRow(Icons.access_time_rounded, d.openHours),
                  _detailRow(Icons.payments_rounded, AppFormatters.rupiah(d.ticketPrice)),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(spacing: 8, runSpacing: 8, children: d.tags.map((tag) => Chip(label: Text(tag))).toList()),
                  const SizedBox(height: AppSpacing.lg),
                  PremiumPrimaryButton(label: 'Buka Navigasi', icon: Icons.map_rounded, onPressed: _openMap),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
