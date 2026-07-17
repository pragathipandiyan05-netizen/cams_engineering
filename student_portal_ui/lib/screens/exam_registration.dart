import 'package:flutter/material.dart';

class ExamRegistrationScreen extends StatefulWidget {
  const ExamRegistrationScreen({super.key});

  @override
  State<ExamRegistrationScreen> createState() => _ExamRegistrationScreenState();
}

class _ExamRegistrationScreenState extends State<ExamRegistrationScreen> {
  bool _isOopSelected = true;
  bool _isDsSelected = true;
  bool _isDigitalElecSelected = false;

  @override
  Widget build(BuildContext context) {
    int selectedCount = 0;
    if (_isOopSelected) selectedCount++;
    if (_isDsSelected) selectedCount++;
    if (_isDigitalElecSelected) selectedCount++;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Exam Registration',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Campus OS / Portal / Exam Registration',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF64748B),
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
          const SizedBox(height: 32),
          // Content Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Exam Registration',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDBEAFE),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text(
                        'April 2024 Exams',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1D4ED8),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // List of courses
                _buildCourseItem(
                  'Object Oriented Programming',
                  'CS301 - 4 Credits',
                  'Eligible',
                  '₹750',
                  isSelected: _isOopSelected,
                  isEligible: true,
                  onChanged: (val) {
                    setState(() => _isOopSelected = val ?? false);
                  },
                ),
                const SizedBox(height: 16),
                _buildCourseItem(
                  'Data Structures',
                  'CS302 - 4 Credits',
                  'Eligible',
                  '₹750',
                  isSelected: _isDsSelected,
                  isEligible: true,
                  onChanged: (val) {
                    setState(() => _isDsSelected = val ?? false);
                  },
                ),
                const SizedBox(height: 16),
                _buildCourseItem(
                  'Mathematics II',
                  'MA201 - 3 Credits',
                  'Attendance below 75%',
                  '₹750',
                  isSelected: false,
                  isEligible: false,
                  onChanged: null,
                ),
                const SizedBox(height: 16),
                _buildCourseItem(
                  'Digital Electronics',
                  'EC201 - 3 Credits',
                  'Eligible',
                  '₹750',
                  isSelected: _isDigitalElecSelected,
                  isEligible: true,
                  onChanged: (val) {
                    setState(() => _isDigitalElecSelected = val ?? false);
                  },
                ),
                const SizedBox(height: 32),
                // Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$selectedCount subject(s) selected',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3B82F6),
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Proceed to Pay',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseItem(
    String title,
    String subtitle,
    String status,
    String price, {
    required bool isSelected,
    required bool isEligible,
    required ValueChanged<bool?>? onChanged,
  }) {
    Color borderColor = Colors.grey[300]!;
    Color bgColor = Colors.transparent;
    if (isSelected) {
      borderColor = const Color(0xFF3B82F6);
      bgColor = const Color(0xFFEFF6FF); // very light blue
    } else if (!isEligible) {
      borderColor = const Color(0xFFFECDD3); // light rose
      bgColor = const Color(0xFFFFF1F2); // very light rose
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor, width: 1.5),
      ),
      child: Row(
        children: [
          Checkbox(
            value: isSelected,
            onChanged: onChanged,
            activeColor: const Color(0xFF3B82F6),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            side: BorderSide(color: Colors.grey[400]!),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isEligible ? const Color(0xFF1E293B) : Colors.grey[400],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: isEligible ? Colors.grey[500] : Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                status,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isEligible ? const Color(0xFF10B981) : const Color(0xFFF43F5E), // Green or Red
                ),
              ),
              const SizedBox(height: 4),
              Text(
                price,
                style: TextStyle(
                  fontSize: 13,
                  color: isEligible ? Colors.grey[500] : Colors.grey[400],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
