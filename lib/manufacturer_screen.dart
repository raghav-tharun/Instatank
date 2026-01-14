import 'package:flutter/material.dart';
import 'order_option_screen.dart';
import 'widgets/manufacturer_card.dart';

class ManufacturerScreen extends StatelessWidget {
  final String category;
  const ManufacturerScreen({super.key, required this.category});

  final Map<String, List<String>> manufacturers = const {
    'Gas': ['Shell', 'IndianOil', 'BP', 'HP'],
    'Electric': ['TataPower', 'Ather', 'statiq', 'chargezone'],
  };

  @override
  Widget build(BuildContext context) {
    final list = manufacturers[category] ?? [];
    return Scaffold(
      appBar: AppBar(title: Text('$category Manufacturers')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: list.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 3 / 2,
          ),
          itemBuilder: (context, index) {
            final name = list[index];
            return ManufacturerCard(
              name: name,
              logoPath: 'assets/manufacturers/$name.png',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderOptionScreen(
                      fuelType: '$category - $name',
                      category: category,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
