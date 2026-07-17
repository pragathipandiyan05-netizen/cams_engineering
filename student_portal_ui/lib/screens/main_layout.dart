import 'package:flutter/material.dart';
import '../widgets/sidebar.dart';
import '../widgets/top_bar.dart';
import 'dashboard.dart';
import 'academic_calendar.dart';
import 'my_profile.dart';
import 'timetable.dart';
import 'attendance.dart';
import 'marks.dart';
import 'exam_timetable.dart';
import 'exam_registration.dart';
import 'hall_ticket.dart';
import 'fees.dart';
import 'library.dart';
import 'hostel.dart';
import 'transport.dart';
import 'achievements.dart';
import 'extra_courses.dart';
import 'grievance.dart';
import 'certificates.dart';
import 'placement.dart';
import 'medical_donation.dart';
import 'notifications.dart';
import 'notice_board.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;
  bool _isSidebarCollapsed = false;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const AcademicCalendarScreen(),
    const MyProfileScreen(),
    const TimetableScreen(),
    const AttendanceScreen(),
    const MarksScreen(),
    const ExamTimetableScreen(),
    const ExamRegistrationScreen(),
    const HallTicketScreen(),
    const FeesScreen(),
    const LibraryScreen(),
    const HostelScreen(),
    const TransportScreen(),
    const AchievementsScreen(),
    const ExtraCoursesScreen(),
    const GrievanceScreen(),
    const CertificatesScreen(),
    const PlacementScreen(),
    const MedicalDonationScreen(),
    const NotificationsScreen(),
    const NoticeBoardScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;

    return Scaffold(
      drawer: !isDesktop 
          ? Sidebar(
              selectedIndex: _selectedIndex,
              onItemSelected: _onItemTapped,
              isCollapsed: false,
              onToggleCollapse: () {},
            )
          : null,
      body: Row(
        children: [
          if (isDesktop)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: _isSidebarCollapsed ? 80 : 250,
              child: Sidebar(
                selectedIndex: _selectedIndex,
                onItemSelected: _onItemTapped,
                isCollapsed: _isSidebarCollapsed,
                onToggleCollapse: () {
                  setState(() {
                    _isSidebarCollapsed = !_isSidebarCollapsed;
                  });
                },
              ),
            ),
          Expanded(
            child: Column(
              children: [
                TopBar(isDesktop: isDesktop),
                Expanded(
                  child: _screens[_selectedIndex],
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add scroll to top logic if needed
        },
        backgroundColor: const Color(0xFF6366F1), // Indigo/Purple
        child: const Icon(Icons.keyboard_arrow_up, color: Colors.white),
      ),
    );
  }
}
