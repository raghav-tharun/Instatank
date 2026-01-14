import 'package:flutter/material.dart';
import 'order_input_screen.dart';
import 'widgets/bouncy_button.dart';

class OrderOptionScreen extends StatelessWidget {
  final String fuelType;
  final String category;

  const OrderOptionScreen({
    Key? key,
    required this.fuelType,
    required this.category,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Options')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BouncyButton(
              label: 'Select According to Rate',
              color: Colors.blue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderInputScreen(
                      fuelType: fuelType,
                      category: category,
                      option: 'Rate',
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            BouncyButton(
              label: 'Select According to Quantity',
              color: Colors.orange,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderInputScreen(
                      fuelType: fuelType,
                      category: category,
                      option: 'Quantity',
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
