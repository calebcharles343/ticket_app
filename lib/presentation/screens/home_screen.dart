// lib/presentation/screens/home_screen.dart

// Import statements - Flutter's equivalent of React imports
import 'package:flutter/material.dart'; // Core Flutter UI library (like React + ReactDOM)
import '../../core/constants/app_constants.dart'; // Constants file (like a constants.js)
import '../../core/utils/screen_utils.dart'; // Utility for responsive design

// Class definition - Similar to a React functional/class component
class HomeScreen extends StatelessWidget {
  // StatelessWidget = React functional component (no internal state)
  const HomeScreen({
    super.key,
  }); // Constructor with super.key (like React's props)

  // Build method - REQUIRED for all Widgets. This is like the render() method in React
  // It describes what the UI should look like given the current context
  @override
  Widget build(BuildContext context) {
    // 1. CONTEXT: In Flutter, 'context' is similar to React's context but more fundamental
    //    It carries information about the widget's location in the tree and theme data

    // 2. UTILITY CHECKS:
    // isMobile - Check if we're on mobile screen (similar to media queries in CSS)
    final isMobile = ScreenUtils.isMobile(context);

    // isDark - Check if dark mode is enabled (Theme.of(context) = React's useContext(ThemeContext))
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // 3. RETURN WIDGET TREE: Similar to JSX return in React
    return Container(
      // BACKGROUND COLOR: Conditional based on dark mode
      color: isDark ? Colors.grey.shade900 : Colors.amber[50],

      // PADDING: Responsive padding based on screen size
      padding: EdgeInsets.all(
        // ScreenUtils.responsiveDouble() = CSS media queries for different breakpoints
        ScreenUtils.responsiveDouble(
          context: context, // Pass context to access screen size
          mobile: AppConstants.defaultPadding, // Value for mobile
          tablet: AppConstants.defaultPadding * 1.5, // 1.5x for tablet
          desktop: AppConstants.defaultPadding * 2, // 2x for desktop
        ),
      ),

      // COLUMN: Similar to <div style={{display: 'flex', flexDirection: 'column'}}>
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // align-items: flex-start
        children: [
          // children prop = children prop in React
          // Welcome header section
          _buildWelcomeHeader(context, isMobile), // Private helper method
          const SizedBox(
            height: 24,
          ), // Spacer widget (like <div style={{height: 24}}>)
          // Quick stats grid section
          _buildStatsGrid(context, isMobile),
          const SizedBox(height: 24),

          // Recent activity section (Expanded = flex: 1)
          Expanded(child: _buildRecentActivity(context)),
        ],
      ),
    );
  }

  // PRIVATE HELPER METHOD: Similar to a helper function in React component
  // Builds the welcome header section
  Widget _buildWelcomeHeader(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text widget = <p> or <h1> in HTML
        Text(
          'Welcome back,', // text prop = children in React
          style: TextStyle(
            // style prop similar to React's style={{...}}
            fontSize: isMobile ? 18 : 22, // Responsive font size
            color: Colors
                .grey
                .shade600, // Color with shade (like CSS color shades)
          ),
        ),
        Text(
          'Charles!',
          style: TextStyle(
            fontSize: isMobile ? 32 : 42,
            fontWeight: FontWeight.bold, // font-weight: bold
            color: Theme.of(context).colorScheme.primary, // Using theme color
            // Theme.of(context) = useContext(ThemeContext) in React
          ),
        ),
        const SizedBox(height: 8), // Another spacer
        Text(
          'Here\'s what\'s happening with your tickets',
          style: TextStyle(
            fontSize: isMobile ? 14 : 16,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  // Builds the statistics grid
  Widget _buildStatsGrid(BuildContext context, bool isMobile) {
    // DATA ARRAY: Similar to React state/data array
    // List<Map> in Dart = array of objects in JavaScript
    final stats = [
      {
        'title': 'Open Tickets',
        'count': '12',
        'color': Colors.blue, // Material Color object
        'icon': Icons.warning, // Material Icon constant
      },
      {
        'title': 'In Progress',
        'count': '5',
        'color': Colors.orange,
        'icon': Icons.schedule,
      },
      {
        'title': 'Resolved',
        'count': '28',
        'color': Colors.green,
        'icon': Icons.check_circle,
      },
      {
        'title': 'Total',
        'count': '45',
        'color': Colors.purple,
        'icon': Icons.assessment,
      },
    ];

    // COMMENTED OUT GRIDVIEW FOR NOW - UNCOMMENT WHEN READY
    // GridView.builder is similar to .map() in React for rendering lists
    return GridView.builder(
      shrinkWrap: true, // Makes grid take only needed space
      physics: const NeverScrollableScrollPhysics(), // Disables scrolling
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: ScreenUtils.responsiveValue(
          // Responsive columns
          context: context,
          mobile: 2, // 2 columns on mobile
          tablet: 4, // 4 columns on tablet
          desktop: 4, // 4 columns on desktop
        ),
        crossAxisSpacing: 16, // gap between columns
        mainAxisSpacing: 16, // gap between rows
        childAspectRatio: 1.2, // width:height ratio
      ),
      itemCount: stats.length, // Total items (like array length)
      itemBuilder: (context, index) {
        // Builder function = map callback
        final stat = stats[index]; // Access current item
        return Card(
          // Material Card widget
          elevation: 2, // Shadow depth
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16), // padding: 16px all sides
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // center vertically
              children: [
                CircleAvatar(
                  // Circular avatar like React MUI
                  backgroundColor: stat['color'] as Color, // Cast to Color type
                  radius: isMobile ? 20 : 24, // Responsive radius
                  child: Icon(
                    stat['icon'] as IconData, // Cast to IconData
                    color: Colors.white,
                    size: isMobile ? 20 : 24,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  stat['count'] as String,
                  style: TextStyle(
                    fontSize: isMobile ? 24 : 28,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stat['title'] as String,
                  style: TextStyle(
                    fontSize: isMobile ? 12 : 14,
                    color: Colors.grey.shade600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Builds the recent activity section
  Widget _buildRecentActivity(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title
        Text(
          'Recent Activity',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 16),

        // Expanded makes this take remaining space (flex: 1)
        Expanded(
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.cardBorderRadius,
              ),
            ),
            // ListView = Scrollable list (like overflow: auto in CSS)
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: 10, // Number of items (hardcoded for demo)
              separatorBuilder: (context, index) =>
                  const Divider(), // Separator between items
              itemBuilder: (context, index) {
                // Builder for each item
                return ListTile(
                  // Material ListTile = list item with standard layout
                  leading: CircleAvatar(
                    // Leading icon/avatar
                    backgroundColor: _getStatusColor(
                      index,
                    ), // Helper method call
                    child: Icon(
                      _getStatusIcon(index), // Helper method
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    // Main text
                    'Ticket #${1000 + index} updated', // String interpolation
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    // Secondary text
                    '${_getRandomTime(index)} ago • ${_getRandomUser(index)}',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  trailing: Text(
                    // Trailing text
                    _getStatusText(index),
                    style: TextStyle(
                      color: _getStatusColor(index),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  // ==================== HELPER METHODS FOR MOCK DATA ====================
  // These are like utility functions in React components

  Color _getStatusColor(int index) {
    // Arrays in Dart work the same as JavaScript
    final statuses = [Colors.blue, Colors.orange, Colors.green, Colors.red];
    return statuses[index %
        statuses.length]; // Use modulo for cycling through array
  }

  IconData _getStatusIcon(int index) {
    final icons = [Icons.add, Icons.edit, Icons.check, Icons.close];
    return icons[index % icons.length];
  }

  String _getStatusText(int index) {
    final statuses = ['New', 'In Progress', 'Resolved', 'Closed'];
    return statuses[index % statuses.length];
  }

  String _getRandomTime(int index) {
    final times = ['2 min', '15 min', '1 hour', '3 hours', '1 day'];
    return times[index % times.length];
  }

  String _getRandomUser(int index) {
    final users = ['John Doe', 'Jane Smith', 'Mike Johnson', 'Sarah Wilson'];
    return users[index % users.length];
  }
}
