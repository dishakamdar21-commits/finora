import 'package:material_ui/material_ui.dart';

class SavingsScreen extends StatelessWidget {
  const SavingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F6),
      appBar: AppBar(
        title: const Text(
          "Savings Goals",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFFAF9F6),
        elevation: 0,
        foregroundColor: const Color(0xFF171717),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _goal(
            Icons.laptop_mac_rounded,
            "New Laptop",
            "₹35,000 / ₹60,000",
            0.58,
          ),

          _goal(
            Icons.flight_takeoff_rounded,
            "Trip Fund",
            "₹18,000 / ₹40,000",
            0.45,
          ),

          _goal(
            Icons.phone_iphone_rounded,
            "New Phone",
            "₹25,000 / ₹50,000",
            0.50,
          ),
        ],
      ),
    );
  }

  Widget _goal(IconData icon, String title, String amount, double progress) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCEEFF),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon),
              ),
              const SizedBox(width: 14),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            amount,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          LinearProgressIndicator(
            value: progress,
            minHeight: 10,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: const Color(0xFFEEF0F2),
            valueColor: const AlwaysStoppedAnimation(Color(0xFF8DB8E8)),
          ),

          const SizedBox(height: 8),

          Text(
            "${(progress * 100).toInt()}% completed",
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}
