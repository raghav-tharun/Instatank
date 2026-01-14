import 'package:flutter/material.dart';
import 'manufacturer_screen.dart';
import 'widgets/bouncy_button.dart';

class FuelCategoryScreen extends StatelessWidget {
  const FuelCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text('Select Fuel Category')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BouncyButton(
              label: 'Gas',
              color: Colors.blue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ManufacturerScreen(category: 'Gas')),
                );
              },
            ),
            const SizedBox(height: 20),
            BouncyButton(
              label: 'Electric',
              color: Colors.green,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ManufacturerScreen(category: 'Electric')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
