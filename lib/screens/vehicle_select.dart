import 'package:flutter/material.dart';

class VehicleSelectScreen extends StatelessWidget {
  const VehicleSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vehicleOptions = [
      {
        'type': 'Small',
        'vehicle': 'Tata Ace',
        'capacity': '750 kg',
        'price': '₹250'
      },
      {
        'type': 'Medium',
        'vehicle': 'Pickup 8ft',
        'capacity': '1500 kg',
        'price': '₹650'
      },
      {
        'type': 'Heavy',
        'vehicle': 'Pickup 14ft',
        'capacity': '3500 kg',
        'price': '₹750'
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Select Vehicle'),
        backgroundColor: Colors.teal,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: vehicleOptions.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final option = vehicleOptions[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(option['type']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('Vehicle: ${option['vehicle']}'),
                  Text('Capacity: ${option['capacity']}'),
                  Text('Starting from: ${option['price']}'),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/summary');
                      },
                      child: const Text('Move'),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
