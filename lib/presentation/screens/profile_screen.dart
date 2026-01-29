// lib/presentation/screens/profile_screen.dart
import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/screen_utils.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ScreenUtils.isMobile(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: isDark ? Colors.grey.shade900 : Colors.grey.shade50,
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtils.responsiveDouble(
          context: context,
          mobile: AppConstants.defaultPadding,
          tablet: AppConstants.defaultPadding * 1.5,
          desktop: AppConstants.defaultPadding * 2,
        ),
        vertical: isMobile ? 16 : 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile header
            _buildProfileHeader(context, isMobile),
            SizedBox(height: isMobile ? 24 : 32),

            // Stats cards
            _buildStatsCards(context, isMobile),
            SizedBox(height: isMobile ? 24 : 32),

            // Profile sections
            _buildProfileSections(context, isMobile),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, bool isMobile) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(
              radius: isMobile ? 60 : 80,
              backgroundColor: Colors.amber.withAlpha(
                50,
              ), // Using withAlpha instead of withOpacity
              child: Icon(
                Icons.person,
                size: isMobile ? 60 : 80,
                color: Colors.amber,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white, width: 3),
              ),
              padding: const EdgeInsets.all(6),
              child: const Icon(Icons.edit, size: 18, color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Charles Caleb',
          style: TextStyle(
            fontSize: isMobile ? 24 : 28,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'charles.Caleb@example.com',
          style: TextStyle(
            fontSize: isMobile ? 14 : 16,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.amber.withAlpha(
              25,
            ), // Using withAlpha instead of withOpacity
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'Premium User',
            style: TextStyle(
              color: Colors.amber.shade700,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsCards(BuildContext context, bool isMobile) {
    final stats = [
      {'label': 'Tickets Created', 'value': '45'},
      {'label': 'Tickets Resolved', 'value': '28'},
      {'label': 'Avg. Response Time', 'value': '2.4h'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: ScreenUtils.responsiveValue(
          context: context,
          mobile: 1,
          tablet: 3,
          desktop: 3,
        ),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 2.5,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  stat['value']!,
                  style: TextStyle(
                    fontSize: isMobile ? 24 : 28,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stat['label']!,
                  style: TextStyle(
                    fontSize: isMobile ? 12 : 14,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileSections(BuildContext context, bool isMobile) {
    final sections = [
      {
        'title': 'Personal Information',
        'icon': Icons.person_outline,
        'fields': [
          {'label': 'Full Name', 'value': 'Charles Caleb'},
          {'label': 'Email', 'value': 'charles.Caleb@example.com'},
          {'label': 'Phone', 'value': '+1 (555) 123-4567'},
          {'label': 'Location', 'value': 'New York, USA'},
        ],
      },
      {
        'title': 'Account Settings',
        'icon': Icons.settings,
        'fields': [
          {'label': 'Notification Preferences', 'value': 'All notifications'},
          {'label': 'Language', 'value': 'English'},
          {'label': 'Timezone', 'value': 'EST (UTC-5)'},
          {'label': 'Theme', 'value': 'System Default'},
        ],
      },
    ];

    return Column(
      children: sections.map((section) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  section['icon'] as IconData,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  section['title'] as String,
                  style: TextStyle(
                    fontSize: isMobile ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  AppConstants.cardBorderRadius,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: (section['fields'] as List<Map<String, String>>)
                      .map((field) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                field['label']!,
                                style: TextStyle(
                                  fontSize: isMobile ? 14 : 16,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              Text(
                                field['value']!,
                                style: TextStyle(
                                  fontSize: isMobile ? 14 : 16,
                                  fontWeight: FontWeight.w500,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                        );
                      })
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        );
      }).toList(),
    );
  }
}
