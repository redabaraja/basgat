import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int _selectedDurationIndex = 0;
  int _selectedSessionIndex = 0;
  int _selectedTimeIndex = 0;

  final List<String> _durations = ['30 دقيقة', '45 دقيقة', '60 دقيقة'];
  final List<String> _sessions = ['جلسة واحدة', 'جلستان'];
  final List<String> _times = ['02:30 م', '03:30 م', '04:30 م', '05:30 م'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'استشارة جديدة',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.arrow_forward_ios,
              color: Colors.black,
              size: 20,
            ),
            onPressed: () => context.pop(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sessions Section (Moved up)
            _buildSectionTitle('المدة'),
            const SizedBox(height: 12),
            Row(
              children: List.generate(_durations.length, (index) {
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: index != _durations.length - 1 ? 8.0 : 0,
                    ),
                    child: _buildSelectableChip(
                      label: _durations[index],
                      icon: Icons.access_time,
                      isSelected: _selectedDurationIndex == index,
                      onTap: () =>
                          setState(() => _selectedDurationIndex = index),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 24),

            // Duration Section
            _buildSectionTitle('الجلسات'),
            const SizedBox(height: 12),
            Row(
              children: List.generate(_sessions.length, (index) {
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: index != _sessions.length - 1 ? 8.0 : 0,
                    ),
                    child: _buildSelectableChip(
                      label: _sessions[index],
                      icon: Icons.filter_none,
                      isSelected: _selectedSessionIndex == index,
                      onTap: () =>
                          setState(() => _selectedSessionIndex = index),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 24),

            // Time Section
            _buildSectionTitle('الوقت'),
            const SizedBox(height: 12),
            SizedBox(
              height: 45,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _times.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  return _buildTimeChip(
                    _times[index],
                    _selectedTimeIndex == index,
                    () => setState(() => _selectedTimeIndex = index),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // Date Section - Custom Calendar
            _buildSectionTitle('التاريخ'),
            const SizedBox(height: 12),
            _buildCustomCalendar(),

            const SizedBox(height: 24),

            // Payment Methods
            Center(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      // width: 100,
                      color: AppTheme.textPrimary,
                      margin: const EdgeInsets.only(bottom: 12),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'يمكنك الدفع باستخدام',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 12,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Container(
                      height: 1,
                      // width: 100,
                      color: AppTheme.textPrimary,
                      margin: const EdgeInsets.only(bottom: 12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/mada.png', height: 25),
                const SizedBox(width: 16),
                Image.asset('assets/images/visa.png', height: 25),
                const SizedBox(width: 16),
                Image.asset('assets/images/Mastercard.png', height: 25),
                const SizedBox(width: 16),
                Image.asset('assets/images/ApplePay.png', height: 25),
              ],
            ),

            const SizedBox(height: 100), // Spacing
          ],
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
        ),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              context.push('/payment-summary');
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
              'التالي',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          fontFamily: 'Cairo',
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _buildSelectableChip({
    required String label,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryColor.withOpacity(0.1)
              : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : Colors.transparent,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected ? AppTheme.primaryColor : Colors.grey[500],
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? AppTheme.primaryColor : Colors.grey[600],
                fontWeight: FontWeight.w600,
                fontFamily: 'Cairo',
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeChip(String time, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryColor.withOpacity(0.1)
              : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : Colors.transparent,
          ),
        ),
        child: Center(
          child: Text(
            time,
            style: TextStyle(
              color: isSelected ? AppTheme.primaryColor : Colors.grey[600],
              fontWeight: FontWeight.w600,
              fontFamily: 'Cairo',
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCustomCalendar() {
    return Column(
      children: [
        // Days Row
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:
                [
                      'السبت',
                      'الأحد',
                      'الاثنين',
                      'الثلاثاء',
                      'الأربعاء',
                      'الخميس',
                      'الجمعة',
                    ]
                    .map(
                      (day) => Expanded(
                        child: Center(
                          child: Text(
                            day,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 11,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
          ),
        ),
        // Simple 30-day grid starting from "Wednesday" (mocking Jan 2026 based on image)
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 35, // 5 rows
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.0,
          ),
          itemBuilder: (context, index) {
            // Mock Offset for start of month (e.g., starts on 4th day)
            int day = index - 3;

            if (day <= 0 || day > 31) return const SizedBox();

            bool isSelected = day == 7; // Mock selected date

            return GestureDetector(
              onTap: () {},
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? AppTheme.primaryColor
                      : Colors.transparent,
                ),
                alignment: Alignment.center,
                child: Text(
                  '$day',
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
