import 'package:flutter/material.dart';

class SnapshotCard extends StatelessWidget {
  const SnapshotCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Today\'s Snapshot',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 24),
          _buildSnapshotItem('Next class starts at 09:10 AM in CSE Block - Room 204.'),
          const SizedBox(height: 20),
          _buildSnapshotItem('Fee reminder: the second installment is pending and will be shown in the fee section.'),
          const SizedBox(height: 20),
          _buildSnapshotItem('Library summary: 3 books are issued and all are within the due date window.'),
        ],
      ),
    );
  }

  Widget _buildSnapshotItem(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        color: Color(0xFF475569),
        height: 1.5,
      ),
    );
  }
}
