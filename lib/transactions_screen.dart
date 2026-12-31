import 'package:material_ui/material_ui.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F6),
      appBar: AppBar(
        title: const Text(
          "Transactions",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFFAF9F6),
        elevation: 0,
        foregroundColor: const Color(0xFF171717),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _transaction(
            Icons.restaurant_rounded,
            "Food",
            "Today • 01:20 PM",
            "- ₹350",
          ),
          _transaction(
            Icons.shopping_bag_rounded,
            "Shopping",
            "Yesterday • 05:40 PM",
            "- ₹1,200",
          ),
          _transaction(
            Icons.work_rounded,
            "Salary",
            "8 Sep • 10:00 AM",
            "+ ₹30,000",
          ),
          _transaction(
            Icons.directions_bus_rounded,
            "Transport",
            "7 Sep • 09:15 AM",
            "- ₹180",
          ),
          _transaction(
            Icons.movie_rounded,
            "Entertainment",
            "6 Sep • 08:30 PM",
            "- ₹500",
          ),
        ],
      ),
    );
  }

  Widget _transaction(
    IconData icon,
    String title,
    String date,
    String amount,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFDCEEFF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  date,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}