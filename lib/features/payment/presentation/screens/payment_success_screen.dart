import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'تم تأكيد الحجز',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 32),

            // Custom Clipboard Icon
            Container(
              width: 100,
              height: 120, // Approx aspect ratio
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                border: Border.all(color: AppTheme.primaryColor, width: 2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Top Clip
                  Positioned(
                    top: 0,
                    child: Container(
                      width: 50,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: AppTheme.primaryColor,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          bottomRight: Radius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  // Checkmark
                  const Icon(
                    Icons.check,
                    size: 48,
                    color: AppTheme.primaryColor,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'تم حجز موعد الاستشارة بنجاح',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 32),

            // Appointment Details
            Column(
              children: [
                _buildDetailRow(Icons.person_outline, 'المستشار : نور الحربي'),
                _buildDetailRow(Icons.filter_none, 'جلسة واحدة'),
                _buildDetailRow(
                  Icons.access_time,
                  '13 يناير 2026      02:00 م',
                ),
                _buildDetailRow(
                  Icons.videocam_outlined,
                  'نوع الجلسة: مكالمة فيديو',
                ),
              ],
            ),

            const SizedBox(height: 32),

            const Text(
              'سيتم إرسال تذكرة قبل الموعد ب 30 دقيقة',
              style: TextStyle(
                fontSize: 13,
                fontFamily: 'Cairo',
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 48),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  context.push('/profile');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'دفع 120.00 ريال',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end, // RTL alignment
        children: [
          Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              fontFamily: 'Cairo',
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 12),
          Icon(icon, size: 22, color: AppTheme.primaryColor),
        ],
      ),
    );
  }
}
