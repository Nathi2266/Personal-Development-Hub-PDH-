import 'package:flutter/material.dart';

class TeamDashboardReviewManager extends StatefulWidget {
  const TeamDashboardReviewManager({super.key});

  @override
  State<TeamDashboardReviewManager> createState() => _TeamDashboardReviewManagerState();
}

class _TeamDashboardReviewManagerState extends State<TeamDashboardReviewManager> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5), // Light grey background
      appBar: AppBar(
        backgroundColor: const Color(0xFF673AB7), // Purple background
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Implement navigation back functionality here
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Team Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {
              // Implement menu action
              print('Menu pressed');
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Marketing Team Goals Header with Filter
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Marketing Team Goals',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: const [
                        Text(
                          'Filter',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.keyboard_arrow_down, color: Colors.grey, size: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Individual Team Member Goal Cards
            _buildTeamMemberGoalCard(
              name: 'Sarah Johnson',
              goal: 'Increase social media engagement by 25%',
              dueDate: 'Due in 5 days',
              status: 'On Track',
              statusColor: const Color(0xFF8BC34A), // Green
              progress: 0.8, // Example progress for visualization
              progressColor: const Color(0xFF8BC34A), // Green
              ringColor: const Color(0xFFE0E0E0), // Light grey
            ),
            const SizedBox(height: 16),
            _buildTeamMemberGoalCard(
              name: 'Michael Chen',
              goal: 'Launch new product campaign',
              dueDate: 'Overdue 2 days',
              status: 'At Risk',
              statusColor: const Color(0xFFEF5350), // Red
              progress: 0.6, // Example progress for visualization
              progressColor: const Color(0xFFEF5350), // Red
              ringColor: const Color(0xFFE0E0E0), // Light grey
              isOverdue: true,
            ),
            const SizedBox(height: 16),
            _buildTeamMemberGoalCard(
              name: 'Emily Rodriguez',
              goal: 'Improve customer retention rate',
              dueDate: 'Due in 12 days',
              status: 'Ahead',
              statusColor: const Color(0xFF4CAF50), // Darker Green for ahead
              progress: 0.9, // Example progress for visualization
              progressColor: const Color(0xFF4CAF50), // Darker Green
              ringColor: const Color(0xFFE0E0E0), // Light grey
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Chat with team pressed');
        },
        backgroundColor: const Color(0xFF673AB7), // Purple
        child: const Icon(Icons.chat, color: Colors.white),
      ),
    );
  }

  Widget _buildTeamMemberGoalCard({
    required String name,
    required String goal,
    required String dueDate,
    required String status,
    required Color statusColor,
    required double progress,
    required Color progressColor,
    required Color ringColor,
    bool isOverdue = false,
  }) {
    return Card(
      margin: EdgeInsets.zero, // No external margin, controlled by SizedBox
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isOverdue ? BorderSide(color: statusColor, width: 2) : BorderSide.none,
      ),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                SizedBox(
                  width: 50,
                  height: 50,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 6,
                        backgroundColor: ringColor,
                        valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                      ),
                      Text(
                        '${(progress * 100).toInt()}%',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: progressColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              goal,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isOverdue ? statusColor.withOpacity(0.1) : Colors.blue.shade100, // Light blue or light red for overdue
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    dueDate,
                    style: TextStyle(
                      fontSize: 12,
                      color: isOverdue ? statusColor : Colors.blue.shade800, // Dark blue or red for overdue
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1), // Light version of status color
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      fontSize: 12,
                      color: statusColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Add check-in notes...',
                filled: true,
                fillColor: Color(0xFFF0F2F5), // Light grey background for input
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
              minLines: 1,
              maxLines: 3,
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      print('Acknowledge pressed for $name');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF673AB7), // Purple
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Acknowledge',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      print('Stretch Goal pressed for $name');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00C853), // Green
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.add, color: Colors.white, size: 18),
                        SizedBox(width: 4),
                        Text(
                          'Stretch Goal',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
