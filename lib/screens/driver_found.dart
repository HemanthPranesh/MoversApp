import 'package:flutter/material.dart';

class DriverFoundScreen extends StatelessWidget {
  const DriverFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const driverName = 'Jhon Walker';
    const phone = '+91 9876543210';
    const vehicleType = 'Swift Desire';
    const vehicleNumber = 'TN60 AK 1234';
    const cost = '₹250';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Assigned'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              'Driver Found!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.teal[100],
              child: const Icon(Icons.person, size: 50, color: Colors.teal),
            ),
            const SizedBox(height: 10),
            Text(driverName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            Text(phone),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.local_shipping),
              title: Text(vehicleType),
              subtitle: Text('Vehicle No: $vehicleNumber'),
              trailing: Text(cost, style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/thankyou');
              },
              icon: const Icon(Icons.check_circle),
              label: const Text('Ride Complete'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
            )
          ],
        ),
      ),
    );
  }
}
