// lib/presentation/screens/ticket_detail_screen.dart
import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/screen_utils.dart';

class TicketDetailScreen extends StatelessWidget {
  final String ticketId;

  const TicketDetailScreen({super.key, required this.ticketId});

  @override
  Widget build(BuildContext context) {
    final isMobile = ScreenUtils.isMobile(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App bar with flexible space
          SliverAppBar(
            expandedHeight: isMobile ? 200 : 250,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Ticket #$ticketId',
                style: TextStyle(
                  fontSize: isMobile ? 18 : 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.amber.shade500, Colors.amber.shade700],
                  ),
                ),
              ),
            ),
          ),

          // Ticket content
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(
                ScreenUtils.responsiveDouble(
                  context: context,
                  mobile: AppConstants.defaultPadding,
                  tablet: AppConstants.defaultPadding * 1.5,
                  desktop: AppConstants.defaultPadding * 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ticket header with status
                  _buildTicketHeader(context),
                  const SizedBox(height: 24),

                  // Ticket info grid
                  _buildTicketInfoGrid(context, isMobile),
                  const SizedBox(height: 32),

                  // Description
                  _buildSection(
                    context,
                    'Description',
                    'The payment processing system is experiencing intermittent failures during peak hours. This issue affects approximately 15% of transactions and appears to be related to the gateway timeout settings.',
                  ),
                  const SizedBox(height: 32),

                  // Activity timeline
                  _buildActivityTimeline(context),
                ],
              ),
            ),
          ),
        ],
      ),

      // Floating action button for actions
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Show action menu
        },
        icon: const Icon(Icons.edit),
        label: const Text('Update'),
        backgroundColor: Colors.amber,
      ),
    );
  }

  Widget _buildTicketHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Payment Processing Issue',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Created 2 days ago • Updated 5 hours ago',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
        _buildStatusBadge(),
      ],
    );
  }

  Widget _buildStatusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.amber.withAlpha(
          25,
        ), // Using withAlpha instead of withOpacity
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.amber.withAlpha(76)), // ~30% opacity
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.warning, size: 16, color: Colors.amber.shade700),
          const SizedBox(width: 8),
          Text(
            'In Progress',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.amber.shade700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketInfoGrid(BuildContext context, bool isMobile) {
    final infoItems = [
      {'icon': Icons.person, 'label': 'Assignee', 'value': 'John Doe'},
      {'icon': Icons.priority_high, 'label': 'Priority', 'value': 'High'},
      {'icon': Icons.category, 'label': 'Category', 'value': 'Technical'},
      {'icon': Icons.date_range, 'label': 'Due Date', 'value': 'Dec 25, 2023'},
      {'icon': Icons.timer, 'label': 'Time Spent', 'value': '4h 30m'},
      {'icon': Icons.attach_file, 'label': 'Attachments', 'value': '3 files'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: ScreenUtils.responsiveValue(
          context: context,
          mobile: 2,
          tablet: 3,
          desktop: 3,
        ),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 3,
      ),
      itemCount: infoItems.length,
      itemBuilder: (context, index) {
        final item = infoItems[index];
        return Card(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.amber.withAlpha(
                    25,
                  ), // Using withAlpha
                  radius: 20,
                  child: Icon(
                    item['icon'] as IconData,
                    size: 16,
                    color: Colors.amber.shade700,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        item['label'] as String,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['value'] as String,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              content,
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.grey.shade800,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActivityTimeline(BuildContext context) {
    final activities = [
      {
        'action': 'Ticket created',
        'user': 'Charles Caleb',
        'time': '2 days ago',
      },
      {
        'action': 'Assigned to John Doe',
        'user': 'System',
        'time': '2 days ago',
      },
      {
        'action': 'Status changed to In Progress',
        'user': 'John Doe',
        'time': '1 day ago',
      },
      {'action': 'Comment added', 'user': 'John Doe', 'time': '5 hours ago'},
      {'action': 'File attached', 'user': 'John Doe', 'time': '3 hours ago'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Activity Timeline',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 16),
        Column(
          children: activities.asMap().entries.map((entry) {
            final index = entry.key;
            final activity = entry.value;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Timeline dot
                  Column(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: index == 0
                              ? Colors.amber
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      if (index < activities.length - 1)
                        Container(
                          width: 2,
                          height: 40,
                          color: Colors.grey.shade300,
                        ),
                    ],
                  ),
                  const SizedBox(width: 16),

                  // Activity content
                  Expanded(
                    child: Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              activity['action']!,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  activity['user']!,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '•',
                                  style: TextStyle(color: Colors.grey.shade400),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  activity['time']!,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
