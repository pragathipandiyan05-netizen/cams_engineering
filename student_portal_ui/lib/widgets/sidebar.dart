import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;
  final bool isCollapsed;
  final VoidCallback onToggleCollapse;

  const Sidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
    required this.isCollapsed,
    required this.onToggleCollapse,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1E293B),
      child: Column(
        children: [
          // Logo Area
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isCollapsed ? 12.0 : 20.0, vertical: 24.0),
            child: Row(
              mainAxisAlignment: isCollapsed ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: [
                if (!isCollapsed) ...[
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D94A3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text(
                        'S',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Campus OS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                ],
                Tooltip(
                  message: isCollapsed ? 'Expand' : 'Collapse',
                  child: Material(
                    color: isCollapsed ? Colors.transparent : const Color(0xFF334155),
                    borderRadius: BorderRadius.circular(8),
                    child: InkWell(
                      onTap: onToggleCollapse,
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: Icon(
                          isCollapsed ? Icons.arrow_forward : Icons.arrow_back,
                          color: Colors.white70,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildNavItem(0, Icons.bar_chart, 'Dashboard'),
                _buildNavItem(1, Icons.calendar_today, 'Academic Calendar'),
                _buildNavItem(2, Icons.person_outline, 'My Profile'),
                _buildNavItem(3, Icons.schedule, 'Timetable'),
                _buildNavItem(4, Icons.check_circle_outline, 'Attendance'),
                _buildNavItem(5, Icons.trending_up, 'Marks Entry'),
                _buildNavItem(6, Icons.event_note, 'Exam Timetable'),
                _buildNavItem(7, Icons.app_registration, 'Exam Registration'),
                _buildNavItem(8, Icons.credit_card, 'Hall Ticket'),
                _buildNavItem(9, Icons.attach_money, 'Fees / Payments'),
              ],
            ),
          ),
          
          // Logout
          _buildNavItem(10, Icons.logout, 'Logout'),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String title) {
    final isActive = selectedIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Tooltip(
        message: isCollapsed ? title : '',
        child: Material(
          color: isActive ? const Color(0xFF0D94A3) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          child: InkWell(
            onTap: () {
              if (index <= 20) {
                onItemSelected(index);
              }
            },
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: isCollapsed 
                  ? const EdgeInsets.symmetric(vertical: 12)
                  : const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              alignment: isCollapsed ? Alignment.center : Alignment.centerLeft,
              child: isCollapsed
                  ? Icon(
                      icon,
                      color: isActive ? Colors.white : Colors.white70,
                      size: 22,
                    )
                  : Row(
                      children: [
                        Icon(
                          icon,
                          color: isActive ? Colors.white : Colors.white70,
                          size: 22,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            title,
                            style: TextStyle(
                              color: isActive ? Colors.white : Colors.white70,
                              fontSize: 14,
                              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
