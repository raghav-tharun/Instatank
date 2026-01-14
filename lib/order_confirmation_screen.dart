import 'package:flutter/material.dart';

class OrderConfirmationScreen extends StatelessWidget {
  final String fuelType;
  final String category;
  final bool selectByQuantity;
  final double inputValue;
  final String unit;

  const OrderConfirmationScreen({
    Key? key,
    required this.fuelType,
    required this.category,
    required this.selectByQuantity,
    required this.inputValue,
    required this.unit,
  }) : super(key: key);

  static const Map<String, double> rates = {
    'Petrol': 100.5,
    'Diesel': 92.3,
    'CNG': 91.5,
    'Electric': 18,
  };

  @override
  Widget build(BuildContext context) {
    String fuelKey;

    if (fuelType.contains('Petrol')) {
      fuelKey = 'Petrol';
    } else if (fuelType.contains('Diesel')) {
      fuelKey = 'Diesel';
    } else if (fuelType.contains('CNG')) {
      fuelKey = 'CNG';
    } else {
      fuelKey = 'Electric';
    }

    final double rate = rates[fuelKey] ?? 0;

    double amount;
    double quantity;

    // Calculate depending on selection
    if (selectByQuantity) {
      quantity = inputValue;
      amount = quantity * rate;
    } else {
      amount = inputValue;
      quantity = amount / rate;
    }

    // Correct units
    String quantityUnit;
    if (fuelKey == 'Petrol' || fuelKey == 'Diesel') {
      quantityUnit = unit.isNotEmpty ? unit : 'Litre';
    } else if (fuelKey == 'CNG') {
      quantityUnit = 'Kg';
    } else {
      quantityUnit = 'kW';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Confirmation'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Fuel Type: $fuelKey', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 12),
            Text('Rate: ₹${rate.toStringAsFixed(2)} per $quantityUnit',
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 12),
            Text(
              selectByQuantity
                  ? 'Quantity: ${quantity.toStringAsFixed(2)} $quantityUnit'
                  : 'Amount: ₹${amount.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            if (!selectByQuantity)
              Text(
                  'Equivalent Quantity: ${quantity.toStringAsFixed(2)} $quantityUnit',
                  style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Order Confirmed!')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                  elevation: 6,
                ),
                child: const Text(
                  'Place Order',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
