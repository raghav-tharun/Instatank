import 'dart:async';
import 'package:flutter/material.dart';
import 'dart:math';

class DeliveryMapScreen extends StatefulWidget {
  final String fuel;
  final double amount;

  const DeliveryMapScreen({super.key, required this.fuel, required this.amount});

  @override
  State<DeliveryMapScreen> createState() => _DeliveryMapScreenState();
}

class _DeliveryMapScreenState extends State<DeliveryMapScreen> {
  double bikePosition = 0.0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(milliseconds: 200), (t) {
      setState(() {
        bikePosition += 0.02;
        if (bikePosition > 1.0) bikePosition = 1.0;
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final distance = (1.0 + Random().nextDouble() * 5).toStringAsFixed(1);
    return Scaffold(
      appBar: AppBar(title: const Text('Live Tracking')),
      body: Stack(
        children: [
          Container(
            color: Colors.blueGrey.shade100,
          ),
          // Dummy route line
          Positioned(
            top: 200,
            left: 50 + bikePosition * 250,
            child: Icon(Icons.motorcycle, size: 40, color: Colors.red),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('✅ Order Confirmed', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text('Fuel: ${widget.fuel}'),
                  Text('Amount Paid: ₹${widget.amount.toStringAsFixed(2)}'),
                  Text('Distance: $distance km away'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
