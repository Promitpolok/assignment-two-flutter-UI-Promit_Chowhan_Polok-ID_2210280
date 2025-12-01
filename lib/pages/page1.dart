import 'package:flutter/material.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  static const String studentName = "Promit Chowhan Polok";
  static const String studentId = "2210280";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // --- Header ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Color(
                      0xFF5F5CE8,
                    ), // Placeholder background color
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

          // --- Total Balance Card (Alignment Fix) ---
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF5F5CE8), // Primary Purple
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total Balance',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    // Card Icon (Placeholder)
                    const Icon(
                      Icons.credit_card_outlined,
                      color: Colors.white70,
                      size: 24,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Custom alignment for the large balance text - USING RICH TEXT FOR PRECISE ALIGNMENT
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    children: <TextSpan>[
                      // Dollar Sign and large number (e.g., $8,945)
                      TextSpan(
                        text: '\$8,945',
                        style: TextStyle(
                          fontSize: 40, // Larger font size for main value
                          height: 1.0,
                        ),
                      ),
                      // Decimal part (.32) - smaller and slightly lowered
                      TextSpan(
                        text: '.32',
                        style: TextStyle(
                          fontSize: 24, // Smaller font size for decimal
                          height: 1.5, // Used to visually lower the text
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Savings row: Updated to match the single-line structure of the image
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Savings: \$5,500',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Last 30 days: ',
                          style: TextStyle(color: Colors.white, fontSize: 13),
                        ),
                        const Text(
                          '+\$300',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 16,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // --- Action Buttons ---
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              _ActionButton(icon: Icons.send_outlined, label: 'Transfer'),
              _ActionButton(icon: Icons.receipt_long, label: 'Pay Bills'),
              _ActionButton(icon: Icons.trending_up, label: 'Invest'),
            ],
          ),
          const SizedBox(height: 30),

          // --- Recent Transactions ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                'Recent Transactions',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const Text(
                'View All',
                style: TextStyle(
                  color: Color(0xFF5F5CE8),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          const _TransactionItem(
            title: 'Netflix Subscription',
            subtitle: 'Entertainment - Today',
            amount: '\$19.99',
            isCredit: false,
            icon: Icons.live_tv,
          ),
          const _TransactionItem(
            title: 'Coffee Shop',
            subtitle: 'Food & Drink - Today',
            amount: '\$4.50',
            isCredit: false,
            icon: Icons.local_cafe,
          ),
          const _TransactionItem(
            title: 'Salary Deposit',
            subtitle: 'Income - Yesterday',
            amount: '+\$3500.00',
            isCredit: true,
            icon: Icons.payments,
          ),
          const _TransactionItem(
            title: 'Grocery Store',
            subtitle: 'Shopping - Yesterday',
            amount: '\$55.80',
            isCredit: false,
            icon: Icons.shopping_basket,
          ),
          const _TransactionItem(
            title: 'Amazon Purchase',
            subtitle: 'Shopping - 2 days ago',
            amount: '\$120.45',
            isCredit: false,
            icon: Icons.shopping_cart,
          ),
          // Add some padding to make sure the last item is not obscured by the bottom navigation bar
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(16),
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
          child: Icon(icon, color: const Color(0xFF5F5CE8), size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.black87),
        ),
      ],
    );
  }
}

class _TransactionItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final bool isCredit;
  final IconData icon;

  const _TransactionItem({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isCredit,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isCredit ? Colors.green.shade50 : Colors.blueGrey.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: 20,
              color: isCredit ? Colors.green : Colors.blueGrey,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isCredit ? Colors.green : Colors.redAccent,
            ),
          ),
        ],
      ),
    );
  }
}
