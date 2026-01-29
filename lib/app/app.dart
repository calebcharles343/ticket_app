// lib/app/app.dart
import 'package:flutter/material.dart';
import 'theme.dart';
import 'routes.dart';

class TicketApp extends StatelessWidget {
  const TicketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ticket App',
      theme: appTheme,
      initialRoute: Routes.main, // Start with MainScreen which has drawer
      onGenerateRoute: Routes.generateRoute,
    );
  }
}
