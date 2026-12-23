import '../models/crop_price.dart';

/// SAMPLE DATA ONLY — these are illustrative placeholder prices,
/// not real market quotes. Replace with a real data source.
final List<CropPrice> samplePrices = [
  CropPrice(
    id: 'rice',
    name: 'Rice (well-milled)',
    localName: 'Bigas',
    pricePerKg: 48.00,
    region: 'Central Luzon',
    date: DateTime(2026, 12, 22),
  ),
  CropPrice(
    id: 'corn',
    name: 'Corn (yellow)',
    localName: 'Mais',
    pricePerKg: 18.50,
    region: 'Northern Mindanao',
    date: DateTime(2026, 12, 22),
  ),
  CropPrice(
    id: 'onion',
    name: 'Onion (red)',
    localName: 'Sibuyas',
    pricePerKg: 120.00,
    region: 'Ilocos Region',
    date: DateTime(2026, 12, 21),
  ),
  CropPrice(
    id: 'tomato',
    name: 'Tomato',
    localName: 'Kamatis',
    pricePerKg: 60.00,
    region: 'Calabarzon',
    date: DateTime(2026, 12, 21),
  ),
  CropPrice(
    id: 'eggplant',
    name: 'Eggplant',
    localName: 'Talong',
    pricePerKg: 70.00,
    region: 'Western Visayas',
    date: DateTime(2026, 12, 20),
  ),
];
