import 'package:flutter/material.dart';

class QuantityScreen extends StatefulWidget {
  final String category;
  final String manufacturer;
  final String fuelType;

  const QuantityScreen({super.key, required this.category, required this.manufacturer, required this.fuelType});

  @override
  State<QuantityScreen> createState() => _QuantityScreenState();
}

class _QuantityScreenState extends State<QuantityScreen> {
  String selectedUnit = 'Litres';
  final TextEditingController quantityController = TextEditingController();

  // Example market rates per litre (can be updated with API later)
  final Map<String, double> pricePerLitre = {
    'Petrol': 100.8,
    'Diesel': 92.43,
    'CNG': 91.50,
    'Electric Charge': 20.0,
  };

  double calculatePrice(double quantity) {
    double rate = pricePerLitre[widget.fuelType] ?? 0;
    if (selectedUnit == 'Gallons') {
      quantity *= 3.78541; // Convert gallons to litres
    }
    return quantity * rate;
  }

  @override
  void dispose() {
    quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enter Quantity'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Manufacturer: ${widget.manufacturer}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text(
              'Fuel Type: ${widget.fuelType}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ToggleButtons(
              isSelected: [selectedUnit == 'Litres', selectedUnit == 'Gallons'],
              onPressed: (index) {
                setState(() {
                  selectedUnit = index == 0 ? 'Litres' : 'Gallons';
                });
              },
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Litres'),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Gallons'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Quantity',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                double? quantity = double.tryParse(quantityController.text);
                if (quantity == null || quantity <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter a valid quantity')),
                  );
                  return;
                }
                double price = calculatePrice(quantity);
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Order Summary'),
                    content: Text(
                      'Fuel Type: ${widget.fuelType}\n'
                      'Quantity: $quantity $selectedUnit\n'
                      'Price: ₹${price.toStringAsFixed(2)}\n'
                      'Rate per litre: ₹${pricePerLitre[widget.fuelType]?.toStringAsFixed(2)}',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Order Placed Successfully!')),
                          );
                          Navigator.popUntil(context, (route) => route.isFirst);
                        },
                        child: const Text('Place Order'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Place Order'),
            )
          ],
        ),
      ),
    );
  }
}
