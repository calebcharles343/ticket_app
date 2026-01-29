// lib/presentation/widgets/shared/menu_drawer.dart
import 'package:flutter/material.dart';

class MenuDrawer extends StatelessWidget {
  final Function(String) onItemSelected;
  final String? currentRoute;

  const MenuDrawer({
    super.key,
    required this.onItemSelected,
    this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.grey.shade900,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.grey.shade800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Icon(
                    Icons.confirmation_num_outlined,
                    size: 48,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Ticket App',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Manage your tickets',
                    style: TextStyle(color: Colors.grey.shade300, fontSize: 14),
                  ),
                ],
              ),
            ),
            _buildMenuItem(
              context,
              icon: Icons.dashboard,
              title: 'Dashboard',
              route: '/home',
              isSelected: currentRoute == '/home',
            ),
            _buildMenuItem(
              context,
              icon: Icons.list_alt,
              title: 'My Tickets',
              route: '/tickets',
              isSelected: currentRoute == '/tickets',
            ),
            _buildMenuItem(
              context,
              icon: Icons.person,
              title: 'Profile',
              route: '/profile',
              isSelected: currentRoute == '/profile',
            ),
            const Divider(color: Colors.grey),
            _buildMenuItem(
              context,
              icon: Icons.settings,
              title: 'Settings',
              route: '/settings',
              isSelected: currentRoute == '/settings',
            ),
            _buildMenuItem(
              context,
              icon: Icons.help_outline,
              title: 'Help & Support',
              route: '/help',
              isSelected: currentRoute == '/help',
            ),
            const Divider(color: Colors.grey),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red.shade300),
              title: Text(
                'Logout',
                style: TextStyle(color: Colors.red.shade300),
              ),
              onTap: () {
                Navigator.pop(context); // Close drawer
                _logout(context); // Call logout method
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String route,
    bool isSelected = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Colors.amber[500] : Colors.grey.shade300,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? Colors.amber[500] : Colors.grey.shade100,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      tileColor: isSelected
          ? Colors.grey.shade800.withOpacity(0.5) // Fix the deprecated method
          : Colors.transparent,
      onTap: () {
        Navigator.pop(context); // Close drawer
        onItemSelected(route);
      },
    );
  }

  // Implement logout logic
  void _logout(BuildContext context) {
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
              Navigator.pop(context); // Close dialog
              // TODO: Implement actual logout logic
              // For now, just show a message
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Logged out successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
