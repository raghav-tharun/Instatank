import 'package:flutter/material.dart';
import 'order_confirmation_screen.dart';

class OrderInputScreen extends StatefulWidget {
  final String fuelType;
  final String category;
  final String option; // 'Rate' or 'Quantity'

  const OrderInputScreen({
    Key? key,
    required this.fuelType,
    required this.category,
    required this.option,
  }) : super(key: key);

  @override
  State<OrderInputScreen> createState() => _OrderInputScreenState();
}

class _OrderInputScreenState extends State<OrderInputScreen> {
  final TextEditingController _inputController = TextEditingController();
  late String selectedUnit;

  final Map<String, List<String>> units = {
    'Petrol': ['Litre', 'Gallon'],
    'Diesel': ['Litre', 'Gallon'],
    'CNG': ['Kg'],
    'Electric': ['kW'],
  };

  late String fuelKey;
  late List<String> availableUnits;

  @override
  void initState() {
    super.initState();

    if (widget.fuelType.contains('Petrol')) {
      fuelKey = 'Petrol';
    } else if (widget.fuelType.contains('Diesel')) {
      fuelKey = 'Diesel';
    } else if (widget.fuelType.contains('CNG')) {
      fuelKey = 'CNG';
    } else {
      fuelKey = 'Electric';
    }

    availableUnits = units[fuelKey] ?? [];
    selectedUnit = availableUnits.isNotEmpty ? availableUnits[0] : '';
  }

  @override
  Widget build(BuildContext context) {
    final bool selectByQuantity = widget.option == 'Quantity';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Input'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (selectByQuantity)
              DropdownButtonFormField<String>(
                value: selectedUnit.isNotEmpty ? selectedUnit : null,
                decoration: const InputDecoration(
                  labelText: 'Select Unit',
                  border: OutlineInputBorder(),
                ),
                items: availableUnits
                    .map(
                      (unit) => DropdownMenuItem(
                        value: unit,
                        child: Text(unit),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedUnit = value ?? '';
                  });
                },
              ),
            if (selectByQuantity) const SizedBox(height: 16),
            TextFormField(
              controller: _inputController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: selectByQuantity ? 'Enter Quantity' : 'Enter Amount',
                border: const OutlineInputBorder(),
                prefixText: selectByQuantity ? '' : '₹ ',
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
                elevation: 6,
              ),
              onPressed: () {
                final inputValue =
                    double.tryParse(_inputController.text.trim()) ?? 0;

                if (inputValue <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter a valid number')),
                  );
                  return;
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderConfirmationScreen(
                      fuelType: widget.fuelType,
                      category: widget.category,
                      selectByQuantity: selectByQuantity,
                      inputValue: inputValue,
                      unit: selectByQuantity ? selectedUnit : '',
                    ),
                  ),
                );
              },
              child: const Text(
                'Confirm Order',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
