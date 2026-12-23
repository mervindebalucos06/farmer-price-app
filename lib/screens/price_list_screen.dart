import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/crop_providers.dart';
import '../utils/formatters.dart';
import 'price_detail_screen.dart';

class PriceListScreen extends ConsumerWidget {
  const PriceListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prices = ref.watch(cropPricesProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Crop Prices')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: prices.length,
        itemBuilder: (context, index) {
          final crop = prices[index];
          return Card(
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              title: Text(crop.name, style: theme.textTheme.titleMedium),
              subtitle: Text('${crop.localName} · ${crop.region}'),
              trailing: Text(
                '${formatPeso(crop.pricePerKg)} / ${crop.unit}',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => PriceDetailScreen(cropId: crop.id),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
