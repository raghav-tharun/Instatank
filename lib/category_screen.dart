import 'package:flutter/material.dart';
import 'manufacturer_screen.dart';

class CategoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Choose Category')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            categoryCard(
              context,
              'Gas Fuel',
              Icons.local_gas_station,
              Colors.orange,
            ),
            SizedBox(height: 20),
            categoryCard(
              context,
              'Electric',
              Icons.electric_car,
              Colors.green,
            ),
          ],
        ),
      ),
    );
  }

  Widget categoryCard(
      BuildContext context, String title, IconData icon, Color color) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ManufacturerScreen(category: title),
          ),
        );
      },
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.white),
              SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(fontSize: 26, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
