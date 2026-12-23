/// A single price quote for a crop in a given region on a given date.
class CropPrice {
  const CropPrice({
    required this.id,
    required this.name,
    required this.localName,
    required this.pricePerKg,
    required this.region,
    required this.date,
    this.unit = 'kg',
  });

  final String id;

  /// English name, e.g. "Tomato".
  final String name;

  /// Filipino name, e.g. "Kamatis".
  final String localName;

  /// Price in Philippine pesos per [unit].
  final double pricePerKg;

  final String unit;
  final String region;
  final DateTime date;
}
