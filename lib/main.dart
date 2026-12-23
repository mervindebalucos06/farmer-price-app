import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'screens/price_list_screen.dart';

void main() {
  runApp(const ProviderScope(child: FarmerPriceApp()));
}

class FarmerPriceApp extends StatelessWidget {
  const FarmerPriceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crop Prices',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const PriceListScreen(),
    );
  }
}
