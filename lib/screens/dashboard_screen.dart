import 'package:flutter/material.dart';
import 'package:bitsdojo_window/bitsdojo_window.dart';
import 'add_student.dart';
import 'students_list_screen.dart';
import '../data/database.dart';
import 'rasea_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  int _hoveredIndex = -1;

  final List<Map<String, dynamic>> _sidebarItems = [
    {
      'icon': Icons.dashboard_customize_outlined,
      'title': 'لوحة البيانات العامة',
      'iconSelected': Icons.dashboard_customize,
    },
    {
      'icon': Icons.person_add_alt_1_outlined,
      'title': 'تسجيل طالب',
      'iconSelected': Icons.person_add_alt_1,
    },
    {
      'icon': Icons.people_outline,
      'title': 'قائمة الطلاب',
      'iconSelected': Icons.people,
    },
    {
      'icon': Icons.auto_awesome_outlined,
      'title': 'المساعد الذكي',
      'iconSelected': Icons.auto_awesome,
    },
    {
      'icon': Icons.design_services,
      'title': 'التعديل والطباعة',
      'iconSelected': Icons.design_services,
    },
    {
      'icon': Icons.edit_note_outlined,
      'title': 'مصمم البطاقة',
      'iconSelected': Icons.edit_note,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: Column(
        children: [
          // الشريط العلوي
          Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: WindowTitleBarBox(
              child: Row(
                children: [
                  const SizedBox(width: 130),
                  Expanded(
                    child: MoveWindow(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF1A237E), Color(0xFF0D47A1)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.school,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            "أعدادية الحرية المهنية المسائية",
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                              color: Color(0xFF1A237E),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      MinimizeWindowButton(
                        colors: WindowButtonColors(
                          iconNormal: Colors.grey[700],
                          mouseOver: Colors.grey[200],
                        ),
                      ),
                      MaximizeWindowButton(
                        colors: WindowButtonColors(
                          iconNormal: Colors.grey[700],
                          mouseOver: Colors.grey[200],
                        ),
                      ),
                      CloseWindowButton(
                        colors: WindowButtonColors(
                          iconNormal: Colors.grey[700],
                          mouseOver: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                // المحتوى الرئيسي (اليسار)
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: _buildContent(),
                    ),
                  ),
                ),
                // القائمة الجانبية (اليمين)
                Container(
                  width: 260,
                  margin: const EdgeInsets.symmetric(vertical: 24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1A237E), Color(0xFF0D47A1)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    children: List.generate(_sidebarItems.length, (index) {
                      final item = _sidebarItems[index];
                      final isSelected = _selectedIndex == index;
                      final isHovered = _hoveredIndex == index;
                      return MouseRegion(
                        onEnter: (_) {
                          setState(() {
                            _hoveredIndex = index;
                          });
                        },
                        onExit: (_) {
                          setState(() {
                            _hoveredIndex = -1;
                          });
                        },
                        child: _buildSidebarItem(
                          index,
                          isSelected ? item['iconSelected'] : item['icon'],
                          item['title'],
                          isSelected,
                          isHovered,
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    switch (_selectedIndex) {
      case 0:
        return const DashboardContentm();
      case 1:
        return const AddStudentScreen();
      case 2:
        return const StudentsListScreen();
      case 3:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.auto_awesome,
                size: 60,
                color: Colors.grey[300],
              ),
              const SizedBox(height: 16),
              Text(
                '🤖 المساعد الذكي',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[500],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'قيد التطوير...',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
        );
      case 4:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.design_services,
                size: 60,
                color: Colors.grey[300],
              ),
              const SizedBox(height: 16),
              Text(
                '🖨️ التعديل والطباعة',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[500],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'قيد التطوير...',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
        );
      case 5:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.edit_note,
                size: 60,
                color: Colors.grey[300],
              ),
              const SizedBox(height: 16),
              Text(
                '🎨 مصمم البطاقة',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[500],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'قيد التطوير...',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
        );
      default:
        return const Center(child: Text('الصفحة قيد التطوير'));
    }
  }

  Widget _buildSidebarItem(
    int index,
    IconData icon,
    String title,
    bool isSelected,
    bool isHovered,
  ) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.white.withValues(alpha: 0.2)
              : isHovered
                  ? Colors.white.withValues(alpha: 0.1)
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(
                  color: Colors.white.withValues(alpha: 0.3),
                  width: 1,
                )
              : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: isSelected ? 24 : 22,
              color: isSelected
                  ? const Color(0xFFC9A84C)
                  : isHovered
                      ? Colors.white.withValues(alpha: 0.9)
                      : Colors.white.withValues(alpha: 0.7),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : isHovered
                          ? Colors.white.withValues(alpha: 0.95)
                          : Colors.white.withValues(alpha: 0.7),
                  fontSize: isSelected ? 15 : 14,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  letterSpacing: isSelected ? 0.5 : 0,
                ),
              ),
            ),
            if (isSelected)
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  color: const Color(0xFFC9A84C),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
