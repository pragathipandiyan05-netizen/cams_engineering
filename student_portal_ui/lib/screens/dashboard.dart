import 'package:flutter/material.dart';
import '../widgets/summary_card.dart';
import '../widgets/snapshot_card.dart';
import '../widgets/notifications_card.dart';
import '../widgets/dashboard_features.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dashboard Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Dashboard',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Campus OS / Portal / Dashboard',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF64748B), // Colors.grey[600]
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F7FA),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  'ACADEMIC YEAR 2023-24',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0D94A3),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Summary Cards
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = 4;
              if (constraints.maxWidth < 600) {
                crossAxisCount = 1;
              } else if (constraints.maxWidth < 900) {
                crossAxisCount = 2;
              }
              
              final double cardWidth = (constraints.maxWidth - (20 * (crossAxisCount - 1))) / crossAxisCount;

              return Wrap(
                spacing: 20,
                runSpacing: 20,
                children: [
                  SizedBox(
                    width: cardWidth,
                    child: const SummaryCard(
                      title: 'Attendance',
                      value: '82.5%',
                      subtitle: 'Good Standing',
                      valueColor: Color(0xFF8B5CF6),
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: const SummaryCard(
                      title: 'CGPA',
                      value: '8.45',
                      subtitle: 'Current Semester',
                      valueColor: Color(0xFF3B82F6),
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: const SummaryCard(
                      title: 'Pending Fees',
                      value: '₹25,000',
                      subtitle: '2 Semesters',
                      valueColor: Color(0xFFF97316),
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: const SummaryCard(
                      title: 'Books Issued',
                      value: '3',
                      subtitle: '0 Overdue',
                      valueColor: Color(0xFF10B981),
                    ),
                  ),
                ],
              );
            },
          ),
          // Bottom Section
          const DashboardFeatures(),
        ],
      ),
    );
  }
}
