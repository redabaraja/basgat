import 'package:basgat/features/home/presentation/screens/payment_summary_screen2.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class CourseDetailsScreen extends StatefulWidget {
  const CourseDetailsScreen({super.key});

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    // Custom App Bar
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.arrow_back_ios,
                              color: Colors.black,
                            ),
                            onPressed: () => context.pop(),
                          ),
                          const Text(
                            'بداية المشروع من الصفر',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.bookmark_border,
                              color: Colors.black,
                            ),
                            onPressed: () {
                              context.push('/favorites');
                            },
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Video Placeholder
                          Container(
                            height: 200,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              image: const DecorationImage(
                                image: AssetImage('assets/images/cource.png'),
                                fit: BoxFit.cover,
                              ),
                              color: Colors.grey[300],
                            ),
                            child: Center(
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 30,
                                child: const Icon(
                                  Icons.play_arrow,
                                  color: AppTheme.primaryColor,
                                  size: 30,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Course Title
                          const Text(
                            'بداية المشروع من الصفر',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Rating and Duration
                          Row(
                            children: [
                              const SizedBox(width: 16),
                              const Icon(
                                Icons.play_circle_outline,
                                size: 16,
                                color: Colors.grey,
                              ),
                              const SizedBox(width: 4),
                              const Text(
                                '28 فيديو',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontFamily: 'Cairo',
                                ),
                              ),

                              const SizedBox(width: 16),
                              const Icon(
                                Icons.access_time,
                                size: 16,
                                color: Colors.grey,
                              ),
                              const SizedBox(width: 4),
                              const Text(
                                '6 ساعات 30د',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontFamily: 'Cairo',
                                ),
                              ),

                              Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryColor.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: const [
                                    Icon(
                                      Icons.star,
                                      color: Colors.orange,
                                      size: 16,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      '4.9',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // Tabs
                          const _CourseTabs(),

                          const SizedBox(
                            height: 100,
                          ), // Bottom padding for footer
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Fixed Bottom Bar
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            '399 ريال',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const PaymentSummaryScreen2(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(48),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text(
                            'انضم الان',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CourseTabs extends StatefulWidget {
  const _CourseTabs();

  @override
  State<_CourseTabs> createState() => _CourseTabsState();
}

class _CourseTabsState extends State<_CourseTabs>
    with SingleTickerProviderStateMixin {
  late final TabController _controller;

  final Color _borderGrey = const Color(0xFFE6E8EC);
  final Color _textGrey = const Color(0xFF9AA0A6);
  final Color _green = AppTheme.primaryColor;
  final Color _greenSoft = const Color(0xFFEAF4EF);

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Pills bar
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: _borderGrey),
          ),
          child: TabBar(
            controller: _controller,
            indicator: BoxDecoration(
              color: _greenSoft,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: _green, width: 1),
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: Colors.transparent,
            overlayColor: const MaterialStatePropertyAll(Colors.transparent),
            labelColor: _green,
            unselectedLabelColor: _textGrey,
            labelStyle: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
            unselectedLabelStyle: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            tabs: const [
              Tab(text: 'وصف الدورة'),
              Tab(text: 'محتوى الدورة'),
              Tab(text: 'التعليقات'),
            ],
          ),
        ),

        const SizedBox(height: 16),

        SizedBox(
          height: 400, // Adjust height as needed
          child: TabBarView(
            controller: _controller,
            physics: const BouncingScrollPhysics(),
            children: [
              _DescriptionTabContent(textGrey: _textGrey),
              _ContentTabContent(),
              _ReviewsTabContent(green: _green, borderGrey: _borderGrey),
            ],
          ),
        ),
      ],
    );
  }
}

class _DescriptionTabContent extends StatelessWidget {
  final Color textGrey;
  const _DescriptionTabContent({required this.textGrey});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Text(
        'دورة مخصصة لشرح أساسيات إدارة المشاريع من البداية، مع التركيز على التخطيط، تنظيم العمل، وتوزيع المهام لضمان تنفيذ المشروع بشكل منظم وناجح. خاصة في بيئات العمل الرقمية ومجالات التصميم.',
        textAlign: TextAlign.right,
        style: TextStyle(
          fontSize: 14,
          color: textGrey,
          height: 1.7,
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _ContentTabContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey[100],
                child: const Icon(
                  Icons.play_arrow,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'مقدمة عن بداية المشروع',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '04:28 د',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        );
      },
    );
  }
}

class _ReviewsTabContent extends StatelessWidget {
  final Color green;
  final Color borderGrey;
  const _ReviewsTabContent({required this.green, required this.borderGrey});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'الأحدث',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 12,
                color: Colors.grey[500],
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'التعليقات (124)',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 16,
                color: green,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        Expanded(
          child: ListView.separated(
            physics: const BouncingScrollPhysics(),
            itemCount: 3,
            separatorBuilder: (_, __) => Divider(color: borderGrey, height: 26),
            itemBuilder: (context, i) {
              return const _ReviewItem();
            },
          ),
        ),
      ],
    );
  }
}

class _ReviewItem extends StatelessWidget {
  const _ReviewItem();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // name + date
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'خ*****',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 13,
                color: Colors.grey[700],
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '28 يناير، 2021',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 12,
                color: Colors.grey[500],
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // stars
        Row(
          children: List.generate(
            5,
            (_) => const Icon(Icons.star, size: 18, color: Color(0xFFF5A623)),
          ),
        ),
        const SizedBox(height: 10),

        // review text
        const Text(
          '“دورة ممتازة وشاملة. ساعدتني كثيراً في فهم أساسيات إدارة المشاريع”',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 13,
            height: 1.8,
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),

        Center(
          child: Text(
            'ترجمة',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              color: Colors.grey[500],
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
