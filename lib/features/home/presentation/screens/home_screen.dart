import 'dart:async';
import 'package:basgat/features/home/presentation/wdigets/courceList.dart';
import 'package:basgat/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isSearchVisible = false;
  int _currentImageIndex = 0;
  Timer? _timer;
  final List<String> _bannerImages = [
    'assets/images/greenCardImage1.png',
    'assets/images/greenCardImage2.png',
  ];

  @override
  void initState() {
    super.initState();
    _startImageTimer();
  }

  void _startImageTimer() {
    _timer = Timer.periodic(const Duration(seconds: 7), (timer) {
      if (mounted) {
        setState(() {
          _currentImageIndex = (_currentImageIndex + 1) % _bannerImages.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF9FAFB), // Very light gray background
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Header (Greeting & Icons)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'مرحبا ، أحمد 👋',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Cairo',
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        // Notification Icon
                        Container(
                          width: 40,
                          height: 40,

                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const NotificationsScreen(),
                                ),
                              );
                            },
                            child: Icon(
                              Icons.notifications_outlined,
                              color: Colors.black,
                            ),
                          ),
                        ),

                        // Search Icon
                        InkWell(
                          onTap: () {
                            setState(() {
                              _isSearchVisible = !_isSearchVisible;
                            });
                          },
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            width: 40,
                            height: 40,
                            child: Icon(
                              _isSearchVisible ? Icons.close : Icons.search,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // 2. Search Bar
                if (_isSearchVisible) ...[
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    child: TextField(
                      textAlign: TextAlign.right,
                      decoration: InputDecoration(
                        hintText: 'ابحث عن مستشار أو دورة ...',
                        hintStyle: TextStyle(
                          fontFamily: 'Cairo',
                          color: Colors.grey[500],
                          fontSize: 14,
                        ),
                        // suffixIcon: const Icon(
                        //   Icons.filter_list,
                        // ), // Filter on left (LTR) -> Right in RTL
                        prefixIcon: const Icon(Icons.search), // Search on right
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],

                const SizedBox(height: 24),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildCategoryTab('الكل', true),
                      _buildCategoryTab('الاستشارات', false),
                      _buildCategoryTab('الدورات', false),
                      _buildCategoryTab('الموارد البشرية', false),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // 3. Promotional Banner
                // Stack is used to allow the image to overflow and float
                Stack(
                  clipBehavior: Clip.none, // Allow overflow
                  children: [
                    // Green Card Background
                    Container(
                      width: double.infinity,
                      height: 180, // Fixed height for the card
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor,
                        borderRadius: BorderRadius.circular(16),
                        // Optional: Add background pattern if available, or just keeping it consistent
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Left side (Text & Button)
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'خبراء ودورات عملية',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Cairo',
                                    height: 1.4,
                                  ),
                                ),
                                const Text(
                                  'تدعمك في كل مرحلة',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    // fontWeight: FontWeight.bold,
                                    fontFamily: 'Cairo',
                                    height: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ElevatedButton(
                                  onPressed: () {
                                    // Navigation logic
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: AppTheme.primaryColor,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(32),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 10,
                                    ),
                                    minimumSize: const Size(0, 40),
                                  ),
                                  child: const Text('احجز استشارة'),
                                ),
                              ],
                            ),
                          ),
                          // Right side spacer to leave room for the image
                          const Expanded(flex: 2, child: SizedBox()),
                        ],
                      ),
                    ),

                    // Animated Image Positioned
                    _currentImageIndex == 0
                        ? Positioned(
                            // top: -10,
                            bottom: -5,
                            left: 10,
                            width: 170,
                            height: 170,
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 500),
                              child: Image.asset(
                                _bannerImages[_currentImageIndex],
                                key: ValueKey<int>(_currentImageIndex),
                                fit: BoxFit.contain,
                              ),
                            ),
                          )
                        : Positioned(
                            // top: -10,
                            bottom: 0,
                            left: 10,
                            width: 140,
                            height: 190,
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 500),
                              child: Image.asset(
                                _bannerImages[_currentImageIndex],
                                key: ValueKey<int>(_currentImageIndex),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                  ],
                ),

                const SizedBox(
                  height: 40,
                ), // Extra spacing for the bottom overflow
                // 4. Categories / Tabs

                // 5. Featured Section: Consultations
                _buildSectionHeader(title: 'الاستشارات', onViewAll: () {}),
                const SizedBox(height: 16),
                SizedBox(
                  height: 270,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 3,
                    separatorBuilder: (_, __) => const SizedBox(width: 16),
                    itemBuilder: (context, index) =>
                        _buildConsultantCard(index),
                  ),
                ),

                const SizedBox(height: 32),

                // 6. Featured Section: Courses
                _buildSectionHeader(title: 'دورات مختارة لك', onViewAll: () {}),
                const SizedBox(height: 16),
                CoursesListScreen(),
                // SizedBox(
                //   height: 140, // Height for horizontal course card
                //   child: ListView.separated(
                //     scrollDirection: Axis.horizontal,
                //     itemCount: 3,
                //     separatorBuilder: (_, __) => const SizedBox(width: 16),
                //     itemBuilder: (context, index) => _buildCourseCard(),
                //   ),
                // ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTab(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(left: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.skyLighter,
        borderRadius: BorderRadius.circular(30),
        // border: isSelected ? null : Border.all(color: Colors.grey[200]!),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? AppTheme.primaryColor : AppTheme.textSecondary,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required VoidCallback onViewAll,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',
            color: Colors.black,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.skyLighter,
            borderRadius: BorderRadius.circular(30),
            // border: isSelected ? null : Border.all(color: Colors.grey[200]!),
          ),
          child: TextButton(
            onPressed: onViewAll,
            child: const Text(
              'الكل >',
              style: TextStyle(color: AppTheme.primaryColor),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildConsultantCard(int index) {
    return InkWell(
      onTap: () => context.push('/consultant-details'),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(12),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // RTL
          children: [
            // Image
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: index % 2 == 0 ? Colors.grey[200] : Colors.grey[400],
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage('assets/images/teacher.png'),
                  ),
                ),
                // child: const Center(
                //   child: Icon(Icons.person, color: Colors.grey, size: 40),
                // ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'عبدالله الفهد',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              textAlign: TextAlign.right,
            ),
            const Text(
              'مستشار قانوني',
              style: TextStyle(color: Colors.grey, fontSize: 12),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 12),
            // Price & Duration
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Icon(Icons.access_time, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                const Text(
                  '30 دقيقة',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),

                const Spacer(),
                const Text(
                  '200 ريال',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Button
            SizedBox(
              width: double.infinity,
              height: 36,
              child: OutlinedButton(
                onPressed: () => context.push('/consultant-details'),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppTheme.primaryColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(48),
                  ),
                  padding: EdgeInsets.zero,
                ),
                child: const Text('احجز جلسة', style: TextStyle(fontSize: 14)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseCard() {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'التسويق الرقمي',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 4),
                const Text(
                  'تعلم استراتيجيات التسويق الحديثة',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '15 درس',
                      style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.play_circle_outline,
                      size: 12,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.school, color: AppTheme.primaryColor),
          ),
        ],
      ),
    );
  }
}
