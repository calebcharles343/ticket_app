import 'package:flutter/material.dart';

class TicketListScreen extends StatelessWidget {
  const TicketListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // No Scaffold here either
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: const Icon(Icons.confirmation_number),
            title: Text('Ticket ${index + 1}'),
            subtitle: const Text('Status: Open'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Navigate to ticket detail
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Opening Ticket ${index + 1}')),
              );
            },
          ),
        );
      },
    );
  }
}
