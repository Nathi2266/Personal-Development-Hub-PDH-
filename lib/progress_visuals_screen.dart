import 'package:flutter/material.dart';

class ProgressVisualsScreen extends StatelessWidget {
  const ProgressVisualsScreen({super.key});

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
          'Progress Visuals',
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
            const Text(
              'Portfolio Overview',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 16),
            // Portfolio Overview Content will go here
            _buildPortfolioOverviewCard(),

            const SizedBox(height: 32),

            const Text(
              'Goals Progress',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 16),
            // Goals Progress Content will go here
            _buildGoalProgressCard(
              title: 'Complete Mobile App',
              dueDate: 'Due in 5 days',
              progress: 0.75,
              daysRemaining: 3,
              progressColor: const Color(0xFF673AB7), // Purple
              backgroundColor: const Color(0xFFEEE8F6), // Light purple
            ),
            const SizedBox(height: 16),
            _buildGoalProgressCard(
              title: 'Learn Data Science',
              dueDate: 'Due in 18 days',
              progress: 0.60,
              daysRemaining: 1,
              progressColor: const Color(0xFF4CAF50), // Green
              backgroundColor: const Color(0xFFE8F5E9), // Light green
            ),
            const SizedBox(height: 16),
            _buildGoalProgressCard(
              title: 'Fitness Challenge',
              dueDate: 'Due in 25 days',
              progress: 0.85,
              daysRemaining: 12,
              progressColor: const Color(0xFFFFCCBC), // Light orange
              backgroundColor: const Color(0xFFFFF3E0), // Lighter orange
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPortfolioOverviewCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 60,
                  height: 60,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: 0.7,
                        strokeWidth: 6,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF673AB7)), // Purple
                      ),
                      const Icon(Icons.architecture_outlined, color: Color(0xFF673AB7), size: 30), // Placeholder icon
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    children: [
                      _buildBurnIndicator(label: 'Burn Down', progress: 0.6, color: const Color(0xFF673AB7).withOpacity(0.3), indicatorColor: const Color(0xFF673AB7)),
                      const SizedBox(height: 8),
                      _buildBurnIndicator(label: 'Burn Up', progress: 0.8, color: const Color(0xFFFFCCBC).withOpacity(0.5), indicatorColor: const Color(0xFFEF5350)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildLinearProgressWithLabel(
              label: 'Time to Due',
              value: 0.75,
              valueText: '12 days left',
              progressColor: const Color(0xFF673AB7),
            ),
            const SizedBox(height: 8),
            _buildLinearProgressWithLabel(
              label: 'Current Streak',
              value: 0.5,
              valueText: '7 days',
              progressColor: const Color(0xFF673AB7),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBurnIndicator({
    required String label,
    required double progress,
    required Color color,
    required Color indicatorColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: color,
          valueColor: AlwaysStoppedAnimation<Color>(indicatorColor),
          minHeight: 10,
        ),
      ],
    );
  }

  Widget _buildLinearProgressWithLabel({
    required String label,
    required double value,
    required String valueText,
    required Color progressColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: LinearProgressIndicator(
                value: value,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                minHeight: 10,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              valueText,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGoalProgressCard({
    required String title,
    required String dueDate,
    required double progress,
    required int daysRemaining,
    required Color progressColor,
    required Color backgroundColor,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      color: backgroundColor,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            SizedBox(
              width: 50,
              height: 50,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 5,
                    backgroundColor: Colors.grey.shade200,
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
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dueDate,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                    minHeight: 5,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: progressColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.local_fire_department, color: Colors.deepOrange, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    '$daysRemaining days',
                    style: TextStyle(
                      fontSize: 12,
                      color: progressColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
