import 'package:flutter/material.dart';

class ManagerPortalDashboard extends StatefulWidget {
  const ManagerPortalDashboard({super.key});

  @override
  State<ManagerPortalDashboard> createState() => _ManagerPortalDashboardState();
}

class _ManagerPortalDashboardState extends State<ManagerPortalDashboard> {
  int _selectedIndex = 0; // Index for the selected navigation item

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5), // Light grey background
      appBar: AppBar(
        backgroundColor: Colors.white, // Changed AppBar color for consistency with the top bar
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black), // Hamburger icon
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text(
          'Manager Portal',
          style: TextStyle(
            color: Color(0xFF333333),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false, // Align title to start
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black), // Notifications icon
            onPressed: () {
              print('Notifications pressed');
            },
          ),
          Container(
            width: 36,
            height: 36,
            margin: const EdgeInsets.only(right: 16.0), // Margin for the person icon
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.person, color: Colors.black),
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.white, // Drawer background color
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(12), // Rounded corners for the drawer
            bottomRight: Radius.circular(12),
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero, // Remove default ListView padding
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 24, 16, 16),
              child: Text(
                'Manager Portal',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
            ),
            _buildNavigationItem(
              icon: Icons.dashboard,
              label: 'Dashboard',
              index: 0,
            ),
            _buildNavigationItem(
              icon: Icons.people_alt,
              label: 'Team Review',
              index: 1,
            ),
            _buildNavigationItem(
              icon: Icons.bar_chart,
              label: 'Progress Visuals',
              index: 2,
            ),
            _buildNavigationItem(
              icon: Icons.gamepad,
              label: 'Gamification',
              index: 3,
            ),
            _buildNavigationItem(
              icon: Icons.folder,
              label: 'Repository & Audit',
              index: 4,
            ),
            _buildNavigationItem(
              icon: Icons.notifications,
              label: 'Alerts & Nudges',
              index: 5,
            ),
            _buildNavigationItem(
              icon: Icons.emoji_events,
              label: 'Season Challenge',
              index: 6,
            ),
            _buildNavigationItem(
              icon: Icons.settings,
              label: 'Settings',
              index: 7,
            ),
            // Using Spacer within ListView is tricky, typically better to calculate height or use Flexible with a sized box
            // For now, let's keep it simple without Spacer and ensure all items fit or scroll.
            // If a fixed bottom item is needed, it would usually be outside the ListView, or ListView.builder is used.
            // For demonstration, I will keep it as a list item.
            _buildNavigationItem(
              icon: Icons.logout,
              label: 'Logout',
              index: 8,
              isLogout: true,
            ),
            const SizedBox(height: 16), // Padding at the bottom
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0, bottom: 16.0), // Adjusted padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dashboard Header (now part of the body, consistent with top bar style)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const SizedBox( // Only Dashboard text now, icons moved to AppBar
                width: double.infinity, // Take full width
                child: Text(
                  'Dashboard',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16), // Spacing after dashboard header
            // AI Recommendations Card
            _buildAiRecommendationsCard(),
            const SizedBox(height: 24),
            // Message Icon (kept in body)
            Center( // Center the message icon
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFF673AB7), // Purple color
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF673AB7).withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.chat_bubble_outline,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Team Progress Summary Card
            _buildTeamProgressSummaryCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationItem({
    required IconData icon,
    required String label,
    required int index,
    bool isLogout = false,
  }) {
    final bool isSelected = _selectedIndex == index;
    final Color textColor = isLogout
        ? const Color(0xFFEF5350) // Red for logout
        : isSelected
            ? Colors.white
            : const Color(0xFF333333); // Dark grey for unselected
    final Color iconColor = isLogout
        ? const Color(0xFFEF5350) // Red for logout
        : isSelected
            ? Colors.white
            : const Color(0xFF333333);
    final Color backgroundColor =
        isSelected ? const Color(0xFF673AB7) : Colors.transparent; // Purple for selected

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {
            setState(() {
              _selectedIndex = index;
              print('$label pressed');
              if (label == 'Team Review') {
                Navigator.pop(context); // Close the drawer
                Navigator.pushNamed(context, '/team_review');
              } else if (label == 'Dashboard') {
                Navigator.pop(context); // Close the drawer
                // Currently on dashboard, no need to navigate, just close drawer
              } else if (label == 'Progress Visuals') {
                Navigator.pop(context); // Close the drawer
                Navigator.pushNamed(context, '/progress_visuals');
              } else if (label == 'Logout') {
                Navigator.pop(context); // Close the drawer
                // Implement logout logic here
                print('Logout pressed');
              } else {
                Navigator.pop(context); // Close the drawer for other items
              }
              // Implement navigation logic here
            });
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(icon, color: iconColor, size: 20),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAiRecommendationsCard() {
    return Container(
      margin: const EdgeInsets.only(left: 16.0, right: 16.0),
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.lightbulb_outline, color: Color(0xFF673AB7), size: 20), // Purple lightbulb
              SizedBox(width: 8),
              Text(
                'AI Recommendations',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Team productivity up 10% this week\nRecommend focus on Project Alpha!',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              print('View Recommendations pressed');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF673AB7), // Purple color
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: const Text(
              'View Recommendations',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTeamProgressSummaryCard() {
    return Container(
      margin: const EdgeInsets.only(left: 16.0, right: 16.0),
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Team Progress Summary',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                child: _buildProgressItem(
                  value: '75%',
                  label: 'Team Progress Goals',
                  progressColor: const Color(0xFF673AB7), // Purple
                  backgroundColor: const Color(0xFFE0E0E0), // Light grey
                ),
              ),
              Expanded(
                child: _buildProgressItem(
                  value: '12',
                  label: 'Goals',
                  progressColor: const Color(0xFF4CAF50), // Green
                  backgroundColor: const Color(0xFFE0E0E0), // Light grey
                ),
              ),
              Expanded(
                child: _buildProgressItem(
                  value: '7',
                  label: 'Team Streak',
                  progressColor: const Color(0xFF673AB7), // Light orange
                  backgroundColor: const Color(0xFFE0E0E0), // Light grey
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressItem({
    required String value,
    required String label,
    required Color progressColor,
    required Color backgroundColor,
  }) {
    return Column(
      children: [
        SizedBox(
          width: 60,
          height: 60,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: label == 'Team Progress Goals' ? 0.75 : 1.0, // Only show progress for goals
                strokeWidth: 8,
                backgroundColor: backgroundColor,
                valueColor: AlwaysStoppedAnimation<Color>(progressColor),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: progressColor == const Color(0xFFFFCCBC) ? Colors.deepOrange : Colors.black, // Adjust color for light orange
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
