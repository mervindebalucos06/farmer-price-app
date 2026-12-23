import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/sample_prices.dart';
import '../models/crop_price.dart';

/// All crop prices. Backed by hardcoded sample data for now; swap for a
/// FutureProvider when a real API is available.
final cropPricesProvider = Provider<List<CropPrice>>((ref) => samplePrices);

/// Looks up a single crop price by id, or null if not found.
final cropPriceByIdProvider = Provider.family<CropPrice?, String>((ref, id) {
  final prices = ref.watch(cropPricesProvider);
  for (final price in prices) {
    if (price.id == id) return price;
  }
  return null;
});
