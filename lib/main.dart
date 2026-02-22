import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'screens/otp_screen.dart';
import 'screens/pickup_screen.dart';
import 'screens/dropoff_screen.dart';
import 'screens/vehicle_select.dart';
import 'screens/booking_summary.dart';
import 'screens/driver_found.dart';
import 'screens/thank_you_screen.dart';

// Add other screens as needed

void main() => runApp(const MoversApp());

class MoversApp extends StatelessWidget {
  const MoversApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mover App',
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/otp': (context) => const OtpScreen(),
        '/pickup': (context) => const PickupScreen(),
        '/dropoff': (context) => const DropoffScreen(),
        '/vehicle': (context) => const VehicleSelectScreen(),
        '/summary': (context) => const BookingSummaryScreen(),
        '/driver': (context) => const DriverFoundScreen(),
        '/thankyou': (context) => const ThankYouScreen(),

        // Add other routes later
      },
    );
  }
}
