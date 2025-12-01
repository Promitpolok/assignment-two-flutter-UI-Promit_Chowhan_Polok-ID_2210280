import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  static const String studentName = "Promit Chowhan Polok";

  // Mock data for spending breakdown, ensuring percentages and colors match the UI image
  final List<Map<String, dynamic>> spendingData = const [
    {
      'category': 'Food & Drink',
      'amount': 450.00,
      'percent': 35,
      'color': Color(0xFFE91E63),
    }, // Red for Food
    {
      'category': 'Shopping',
      'amount': 320.00,
      'percent': 25,
      'color': Color(0xFF5F5CE8),
    }, // Primary Purple/Blue for Shopping
    {
      'category': 'Housing',
      'amount': 280.00,
      'percent': 22,
      'color': Color(0xFFFFC107),
    }, // Amber/Yellow for Housing
    {
      'category': 'Transport',
      'amount': 150.00,
      'percent': 12,
      'color': Color(0xFF4CAF50),
    }, // Green for Transport
    {
      'category': 'Other',
      'amount': 70.00,
      'percent': 6,
      'color': Color(0xFF9E9E9E),
    }, // Grey for Other
  ];

  double get totalExpenses =>
      1270.00; // Hardcoded total based on image value: $1,270.00

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // --- Header (Shared Component) ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Color(0xFF5F5CE8),
                    child: Text(
                      'PCP',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Welcome back,',
                        style: TextStyle(color: Colors.grey),
                      ),
                      Text(
                        studentName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Icon(Icons.notifications_none, color: Colors.black54),
            ],
          ),
          const SizedBox(height: 24),

          // --- Monthly Spending Report Title ---
          Text(
            'Monthly Spending Report',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // --- Total Expenses Summary ---
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Expenses (Last 30 days)',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 8),
                // Alignment Fix: Use a single Text widget for the full amount to prevent alignment issues
                const Text(
                  '-\$1,270.00',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    height: 1.0, // Ensure no extra padding
                  ),
                ),
                const SizedBox(height: 8),
                const Row(
                  children: [
                    Icon(Icons.arrow_upward, color: Colors.redAccent, size: 16),
                    SizedBox(width: 4),
                    Text(
                      'Up 12% from last month',
                      style: TextStyle(color: Colors.redAccent, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // --- Spending Breakdown ---
          Text(
            'Spending Breakdown',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Detailed Breakdown List with individual progress bars
          Column(
            children: [
              for (var data in spendingData)
                _SpendingItem(
                  category: data['category'],
                  amount: data['amount'],
                  percent: data['percent'],
                  color: data['color'],
                  totalExpenses: totalExpenses,
                ),
            ],
          ),
          const SizedBox(height: 100), // Padding for bottom navigation bar
        ],
      ),
    );
  }
}

// Custom Widget for a single spending item row
class _SpendingItem extends StatelessWidget {
  final String category;
  final double amount;
  final int percent;
  final Color color;
  final double totalExpenses;

  const _SpendingItem({
    required this.category,
    required this.amount,
    required this.percent,
    required this.color,
    required this.totalExpenses,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate the fraction of total spent for the bar width
    final double fraction = amount / totalExpenses;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Category Name (Left)
              Text(
                category,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                  fontSize: 15,
                ),
              ),
              // Amount and Percentage (Right)
              Text(
                '\$${amount.toStringAsFixed(2)} (${percent}%)',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Progress Bar
          Container(
            height: 8,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[200], // Background color of the bar
              borderRadius: BorderRadius.circular(4),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: fraction, // Use the calculated fraction for width
                child: Container(
                  decoration: BoxDecoration(
                    color: color, // Foreground color
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
