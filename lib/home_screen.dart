import 'package:flutter/material.dart';
import 'manufacturer_screen.dart';
import 'widgets/bouncy_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('InstaTank')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BouncyButton(
                label: 'Gas',
                color: Colors.redAccent,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ManufacturerScreen(category: 'Gas')),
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
                    MaterialPageRoute(builder: (_) => const ManufacturerScreen(category: 'Electric')),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
