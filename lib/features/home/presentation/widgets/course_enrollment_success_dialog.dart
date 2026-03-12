import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CourseEnrollmentSuccessDialog extends StatelessWidget {
  const CourseEnrollmentSuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Container(
        width: 300,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Container(
              width: 80,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFF2E5C55), // Dark green
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.assignment_turned_in_rounded,
                color: Colors.white,
                size: 50,
              ),
            ),

            // To emulate the clipboard look better if we don't have the asset:
            // Custom drawing or stacking icons could be done, but a simple icon is a good start.
            // The screenshot shows a clipboard with a checkmark.
            // Let's try to find a closer icon or stick with this style.
            const SizedBox(height: 24),

            const Text(
              'تم الانضمام الى الدورة',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E5C55), // Match the icon/theme color
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),

            // Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  context.go('/'); // Navigate to home
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E5C55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'العودة الى الصفحة الرئيسية',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
