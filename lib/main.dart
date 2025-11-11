import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saafsuthraa/provider/booking_provider.dart';
import 'package:saafsuthraa/provider/chat_provider.dart';
import 'package:saafsuthraa/provider/notification_provider.dart';
import 'package:saafsuthraa/provider/profile_provider.dart';
import 'package:saafsuthraa/provider/service_details_provider.dart';
import 'package:saafsuthraa/screen/main_screen.dart';
import 'provider/home_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProvider(create: (_) => ServiceDetailsProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Saaf Suthraa',
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
    );
  }
}
