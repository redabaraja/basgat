import 'package:basgat/features/consultation/presentation/screens/rankingScreen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class ConsultantDetailsScreen extends StatelessWidget {
  const ConsultantDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background/Body
          SingleChildScrollView(
            child: Column(
              children: [
                // Header Section (Green Background)
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryColor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                        ),
                        onPressed: () => context.pop(),
                      ),
                      Row(
                        children: [
                          Icon(Icons.share_outlined, color: Colors.white),
                          SizedBox(width: 16),
                          IconButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const RateConsultantScreen(),
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.bookmark_border,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Profile & Info Content
                Transform.translate(
                  offset: const Offset(0, -50), // Overlap effect
                  child: Column(
                    children: [
                      // Profile Picture
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.brawn,
                          border: Border.all(color: Colors.white, width: 4),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/teacher.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Name & Title
                      const Text(
                        'نور الحربي',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Cairo',
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'استراتيجية أعمال',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Cairo',
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Bio
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          'مساعدة الشركات الناشئة على التوسع وتحسين العمليات وبناء نماذج نمو مستدامة',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                            height: 1.5,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Info Row (Chips/Stats)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildInfoChip(Icons.language, 'العربية'),
                          const SizedBox(width: 12),
                          _buildInfoChip(Icons.work_outline, '12 سنة خبرة'),
                          const SizedBox(width: 12),
                          _buildInfoChip(
                            Icons.videocam_outlined,
                            'كتابية وصوتية',
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      // Specialties Section
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                'التخصصات',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              alignment: WrapAlignment.start,
                              children: [
                                _buildSpecialtyChip('استراتيجيات النمو'),
                                _buildSpecialtyChip('تحليل الأسواق'),
                                _buildSpecialtyChip('دخول الأسواق'),
                                _buildSpecialtyChip('ريادة الأعمال'),
                                _buildSpecialtyChip('تسعير المنتجات'),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ✅ New Tabs Section (Experience, Reviews, Questions) - Like Figma
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: _ConsultantTabs(),
                      ),

                      const SizedBox(height: 90), // Bottom spacer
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
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Price
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              '43.00',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Cairo',
                                color: AppTheme.primaryColor,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Text(
                              'ريال',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Cairo',
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '/ 30 دقيقة',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Booking Button
                  Expanded(
                    flex: 3,
                    child: ElevatedButton(
                      onPressed: () => context.push('/booking'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        elevation: 0,
                      ),
                      child: const Text(
                        'حجز استشارة',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Cairo',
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
    );
  }

  Widget _buildInfoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.grey[700]),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800],
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecialtyChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.grey[700],
          fontSize: 13,
          fontWeight: FontWeight.w500,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }
}

// ===================== ✅ Tabs Widgets (Like Figma) =====================

class _ConsultantTabs extends StatefulWidget {
  const _ConsultantTabs();

  @override
  State<_ConsultantTabs> createState() => _ConsultantTabsState();
}

class _ConsultantTabsState extends State<_ConsultantTabs>
    with SingleTickerProviderStateMixin {
  late final TabController _controller;

  final Color _borderGrey = const Color(0xFFE6E8EC);
  final Color _textGrey = const Color(0xFF9AA0A6);
  final Color _green = AppTheme.primaryColor;
  final Color _greenSoft = const Color(0xFFEAF4EF);

  @override
  void initState() {
    super.initState();
    _controller = TabController(
      length: 3,
      vsync: this,
      initialIndex: 2,
    ); // الخبرة افتراضيًا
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
              Tab(text: 'الخبرة'),
              Tab(text: 'أراء العملاء'),
              Tab(text: 'الأسئلة'),
            ],
          ),
        ),

        const SizedBox(height: 16),

        SizedBox(
          height: 520, // عدّل حسب طول تبويبك
          child: TabBarView(
            controller: _controller,
            physics: const BouncingScrollPhysics(),
            children: [
              _ExperienceTabContent(textGrey: _textGrey),
              _ReviewsTabContent(green: _green, borderGrey: _borderGrey),
              _FaqTabContent(green: _green, borderGrey: _borderGrey),
            ],
          ),
        ),
      ],
    );
  }
}

class _ExperienceTabContent extends StatelessWidget {
  final Color textGrey;
  const _ExperienceTabContent({required this.textGrey});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Text(
        'مساعدة الشركات الناشئة على التوسع وتحسين العمليات وبناء نماذج نمو مستدامة. '
        'عملت مع أكثر من 20 شركة ناشئة في المنطقة.',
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
              'أراء العملاء (124)',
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

        const SizedBox(height: 10),

        Center(
          child: TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.refresh, size: 18),
            label: const Text(
              'عرض جميع التقييمات',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w700,
              ),
            ),
            style: TextButton.styleFrom(foregroundColor: Colors.grey[700]),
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
          '“جلسة ممتازة. ساعدتني في إعادة\nبناء نموذج الإيرادات خلال ساعة واحدة”',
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

class _FaqTabContent extends StatelessWidget {
  final Color green;
  final Color borderGrey;
  const _FaqTabContent({required this.green, required this.borderGrey});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            'الأسئلة الشائعة',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 16,
              color: green,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 10),

        Expanded(
          child: ListView(
            physics: const BouncingScrollPhysics(),
            children: [
              _FaqItem(
                question: 'هل يقدم نصائح تسويقية؟',
                answer:
                    'الإجابة: نعم، بعض من استراتيجيات تطوير الأعمال وتحسين الأداء.',
              ),
              Divider(color: borderGrey, height: 18),
              const _FaqItem(
                question: 'هل يقدم نصائح تسويقية؟',
                answer: '',
                initiallyExpanded: false,
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        Center(
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add),
            label: const Text(
              'اضف سؤالك',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w800,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: green,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            ),
          ),
        ),
      ],
    );
  }
}

class _FaqItem extends StatelessWidget {
  final String question;
  final String answer;
  final bool initiallyExpanded;

  const _FaqItem({
    required this.question,
    required this.answer,
    this.initiallyExpanded = true,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(top: 10),
        title: Row(
          children: [
            Expanded(
              child: Text(
                question,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Text(
              'خ*****',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 12,
                color: Colors.grey[500],
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        trailing: const Icon(Icons.keyboard_arrow_down),
        children: [
          if (answer.isNotEmpty)
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                answer,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 12.5,
                  color: Colors.grey[600],
                  height: 1.8,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
