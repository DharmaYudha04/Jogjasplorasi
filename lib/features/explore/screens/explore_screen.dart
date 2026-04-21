import 'package:flutter/material.dart';

import '../../../core/navigation/app_page_route.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/mock/destinations.dart';
import '../../../widgets/batik_background.dart';
import '../../../widgets/glass_container.dart';
import '../../../widgets/premium_controls.dart';
import '../../../widgets/premium_states.dart';
import '../../../widgets/section_header.dart';
import 'destination_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _query = '';
  String _category = 'Semua';

  @override
  Widget build(BuildContext context) {
    final categories = ['Semua', 'Budaya', 'Sejarah', 'Alam', 'Kuliner'];
    final filtered = mockDestinations.where((item) {
      final byCategory = _category == 'Semua' || item.category == _category;
      final byQuery = item.name.toLowerCase().contains(_query.toLowerCase()) || item.tags.join(' ').toLowerCase().contains(_query.toLowerCase());
      return byCategory && byQuery;
    }).toList();

    final theme = Theme.of(context);
    return Scaffold(
      body: BatikBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              Responsive.horizontalPadding(context),
              AppSpacing.md,
              Responsive.horizontalPadding(context),
              AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  title: 'Explore Jogja',
                  subtitle: 'Cari tempat wisata, budaya, sejarah, dan kuliner favoritmu.',
                ),
                const SizedBox(height: AppSpacing.md),
                PremiumSearchBar(
                  onChanged: (value) => setState(() => _query = value),
                  hintText: 'Cari Malioboro, Gudeg, Keraton...',
                ),
                const SizedBox(height: AppSpacing.sm),
                SizedBox(
                  height: 42,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, index) {
                      final item = categories[index];
                      final selected = _category == item;
                      return FilterChip(
                        label: Text(item),
                        selected: selected,
                        onSelected: (_) => setState(() => _category = item),
                        selectedColor: theme.colorScheme.primary.withOpacity(0.2),
                        backgroundColor: theme.colorScheme.surface.withOpacity(0.6),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                        side: BorderSide(color: theme.dividerColor),
                        showCheckmark: false,
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Expanded(
                  child: filtered.isEmpty
                      ? const PremiumEmptyState(
                          title: 'Tidak ditemukan',
                          message: 'Coba kata kunci atau kategori lain.',
                          icon: Icons.travel_explore_rounded,
                        )
                      : GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: Responsive.adaptiveGridCount(context),
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.78,
                          ),
                          itemCount: filtered.length,
                          itemBuilder: (_, index) {
                            final item = filtered[index];
                            return InkWell(
                              borderRadius: BorderRadius.circular(24),
                              onTap: () => Navigator.of(context).push(AppPageRoute(page: DestinationDetailScreen(destination: item))),
                              child: GlassContainer(
                                padding: EdgeInsets.zero,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: ClipRRect(
                                        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                                        child: Image.network(item.imageUrl, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: Colors.black12)),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                                          const SizedBox(height: 4),
                                          Text(item.category),
                                          const SizedBox(height: 6),
                                          Text(item.funFact, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
