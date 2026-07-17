import 'package:flutter/material.dart';

class NotificationsCard extends StatelessWidget {
  const NotificationsCard({super.key});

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
            'Notifications',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 24),
          _buildNotificationItem(
            'Attendance shortage warning for Mathematics I.',
            const Color(0xFFF0FDF4),
            const Color(0xFF10B981),
          ),
          const SizedBox(height: 16),
          _buildNotificationItem(
            'Fee payment reminder due this week.',
            const Color(0xFFFEFCE8),
            const Color(0xFFEAB308),
          ),
          const SizedBox(height: 16),
          _buildNotificationItem(
            'New achievement certificate uploaded.',
            const Color(0xFFF0FDF4),
            const Color(0xFF10B981),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(String text, Color bgColor, Color textColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          color: const Color(0xFF334155),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
