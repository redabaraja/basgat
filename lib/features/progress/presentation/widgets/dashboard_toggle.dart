import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class DashboardToggle extends StatelessWidget {
  final bool isCoursesMode;
  final Function(bool) onToggle;

  const DashboardToggle({
    super.key,
    required this.isCoursesMode,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5), // Light grey background
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            alignment: isCoursesMode
                ? Alignment.centerRight
                : Alignment.centerLeft,
            child: Container(
              width: 100,
              height: 50,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor, // Green active color
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => onToggle(false), // Consultations
                  behavior: HitTestBehavior.translucent,
                  child: Center(
                    child: Text(
                      'استشارات',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        color: !isCoursesMode ? Colors.white : Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => onToggle(true), // Courses
                  behavior: HitTestBehavior.translucent,
                  child: Center(
                    child: Text(
                      'دوراتك',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        color: isCoursesMode ? Colors.white : Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
