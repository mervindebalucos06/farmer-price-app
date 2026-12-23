import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/crop_providers.dart';
import '../utils/formatters.dart';

class PriceDetailScreen extends ConsumerWidget {
  const PriceDetailScreen({super.key, required this.cropId});

  final String cropId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final crop = ref.watch(cropPriceByIdProvider(cropId));
    final theme = Theme.of(context);

    if (crop == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Crop not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(crop.name)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(crop.localName, style: theme.textTheme.titleLarge),
          const SizedBox(height: 16),
          Card(
            color: theme.colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Text('Price', style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  Text(
                    formatPeso(crop.pricePerKg),
                    style: theme.textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                  Text('per ${crop.unit}', style: theme.textTheme.bodyLarge),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.place_outlined),
                  title: const Text('Region'),
                  subtitle: Text(crop.region),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.calendar_today_outlined),
                  title: const Text('Date'),
                  subtitle: Text(formatDate(crop.date)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
