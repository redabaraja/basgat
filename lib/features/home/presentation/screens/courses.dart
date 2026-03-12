import 'dart:async';
import 'package:basgat/features/home/presentation/wdigets/courceList.dart';
import 'package:basgat/features/home/presentation/wdigets/courceList2.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/sort_sheet.dart';

class Courses extends StatefulWidget {
  const Courses({super.key});

  @override
  State<Courses> createState() => _CoursesState();
}

class _CoursesState extends State<Courses> {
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

                          child: const Icon(
                            Icons.notifications_outlined,
                            color: Colors.black,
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

                // 5. Featured Section: Consultations
                _buildSectionHeader(title: '20 دورة', onViewAll: () {}),

                // 6. Featured Section: Courses
                const SizedBox(height: 16),
                CoursesListScreen2(),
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
            color: Colors.grey,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Sort Button (Mock)
              InkWell(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    builder: (context) => SortSheet(
                      onApply: (selected) {
                        // Handle sort logic here
                      },
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Text(
                        'ترتيب',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(width: 4),

                      Icon(
                        Icons.keyboard_arrow_down,
                        size: 16,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConsultantCard(int index) {
    return Container(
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
                borderRadius: BorderRadius.circular(12),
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
              const Text(
                '30 د',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.access_time, size: 14, color: Colors.grey),

              const Spacer(),
              const Text(
                '200 ر.س',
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
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppTheme.primaryColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.zero,
              ),
              child: const Text('احجز', style: TextStyle(fontSize: 12)),
            ),
          ),
        ],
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
