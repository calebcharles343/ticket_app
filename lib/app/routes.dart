// lib/app/routes.dart
import 'package:flutter/material.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/main_screen.dart';
import '../presentation/screens/profile_screen.dart';
import '../presentation/screens/ticket_list_screen.dart';
import '../presentation/screens/ticket_detail_screen.dart';

class Routes {
  static const home = '/';
  static const main = '/main';
  static const ticketList = '/tickets';
  static const ticketDetail = '/ticket/:id';
  static const profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    // Extract parameters if any
    final args = settings.arguments;

    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case main:
        return MaterialPageRoute(builder: (_) => const MainScreen());
      case ticketList:
        return MaterialPageRoute(builder: (_) => const TicketListScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case ticketDetail:
        // Handle ticket detail with ID parameter
        final ticketId = args is String ? args : 'unknown';
        return MaterialPageRoute(
          builder: (_) => TicketDetailScreen(ticketId: ticketId),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
