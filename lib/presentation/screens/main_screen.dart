// lib/presentation/screens/main_screen.dart
import 'package:flutter/material.dart';
import '../widgets/shared/menu_drawer.dart';
import '../widgets/shared/app_bar.dart';
import 'home_screen.dart';
import 'ticket_list_screen.dart';
import 'profile_screen.dart';
import '../../app/routes.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey =
      GlobalKey<ScaffoldState>(); // Add scaffold key
  String _currentRoute = Routes.home;
  Widget _currentScreen = const HomeScreen();
  String _currentTitle = 'Dashboard';

  void _onMenuItemSelected(String route) {
    setState(() {
      _currentRoute = route;

      switch (route) {
        case Routes.home:
          _currentScreen = const HomeScreen();
          _currentTitle = 'Dashboard';
          break;
        case Routes.ticketList:
          _currentScreen = const TicketListScreen();
          _currentTitle = 'My Tickets';
          break;
        case Routes.profile:
          _currentScreen = const ProfileScreen();
          _currentTitle = 'Profile';
          break;
        default:
          _currentScreen = const HomeScreen();
          _currentTitle = 'Dashboard';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey, // Assign the key
      appBar: CustomAppBar(
        title: _currentTitle,
        elevation: 0,
        showMenuButton: true,
        backgroundColor: Colors.grey.shade800,
        onMenuPressed: () =>
            _scaffoldKey.currentState?.openDrawer(), // Pass callback
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Logout'),
                  content: const Text('Are you sure you want to logout?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Logged out successfully!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      child: const Text(
                        'Logout',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),
      drawer: MenuDrawer(
        onItemSelected: _onMenuItemSelected,
        currentRoute: _currentRoute,
      ),
      body: _currentScreen,
    );
  }
}
