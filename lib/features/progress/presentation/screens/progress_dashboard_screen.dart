import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

/// ✅ Redesigned Progress Dashboard (matches the attached mockups)
/// - Background: light gray
/// - Header: greeting on the right + search/bell on the left
/// - Top tabs: underline style (as in Figma)
/// - Bottom toggle: big pill (دوراتك / استشارات) ABOVE bottom nav
/// - Cards redesigned: courses / consultations / certificates + empty states

class ProgressDashboardScreen extends StatefulWidget {
  const ProgressDashboardScreen({super.key});

  @override
  State<ProgressDashboardScreen> createState() =>
      _ProgressDashboardScreenState();
}

class _ProgressDashboardScreenState extends State<ProgressDashboardScreen>
    with TickerProviderStateMixin {
  bool _isCoursesMode = true; // true = courses, false = consultations

  late final TabController _coursesTabController;
  late final TabController _consultationsTabController;

  int _bottomIndex = 1; // just UI

  @override
  void initState() {
    super.initState();
    _coursesTabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: 0,
    );
    _consultationsTabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: 0,
    );
  }

  @override
  void dispose() {
    _coursesTabController.dispose();
    _consultationsTabController.dispose();
    super.dispose();
  }

  static const _bg = Color(0xFFF5F5F5);
  static const _divider = Color(0xFFE6E8EC);
  static const _muted = Color(0xFF9AA0A6);

  @override
  Widget build(BuildContext context) {
    final activeController = _isCoursesMode
        ? _coursesTabController
        : _consultationsTabController;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,

        // ✅ Bottom Nav (like the mock)
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  // ✅ Header (like the mock)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                    child: Row(
                      children: [
                        // Greeting
                        Row(
                          children: const [
                            Text(
                              'مرحبا، احمد',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(width: 8),
                            Text('👋', style: TextStyle(fontSize: 16)),
                          ],
                        ),

                        const Spacer(),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.search,
                                color: Colors.black87,
                              ),
                              splashRadius: 22,
                            ),
                            IconButton(
                              onPressed: () => context.push('/notifications'),
                              icon: const Icon(
                                Icons.notifications_none,
                                color: Colors.black87,
                              ),
                              splashRadius: 22,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 6),

                  // ✅ Top tabs (underline like mock)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TabBar(
                      controller: activeController,
                      isScrollable: true,
                      labelColor: AppTheme.primaryColor,
                      unselectedLabelColor: const Color(0xFFC0C4CC),
                      indicatorColor: AppTheme.primaryColor,
                      indicatorWeight: 3,
                      indicatorSize: TabBarIndicatorSize.label,
                      padding: const EdgeInsets.only(right: 16),
                      labelStyle: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                      tabs: _isCoursesMode
                          ? const [
                              Tab(text: 'الدورات الحالية'),
                              Tab(text: 'الدورات السابقة'),
                              Tab(text: 'الشهادات'),
                            ]
                          : const [
                              Tab(text: 'الاستشارات القادمة'),
                              Tab(text: 'الاستشارات السابقة'),
                            ],
                    ),
                  ),

                  const SizedBox(height: 10),
                  const Divider(height: 1, color: _divider),

                  // ✅ Content
                  Expanded(
                    child: TabBarView(
                      controller: activeController,
                      physics: const BouncingScrollPhysics(),
                      children: _isCoursesMode
                          ? [
                              _buildCurrentCourses(),
                              _buildPreviousCourses(), // Populated list
                              _buildCertificates(),
                            ]
                          : [
                              _buildUpcomingConsultations(),
                              _buildPreviousConsultations(), // Populated list
                            ],
                    ),
                  ),

                  // space for toggle + bottom nav
                  // space for toggle + bottom nav
                  // const SizedBox(height: 130),
                ],
              ),

              // ✅ Toggle pill ABOVE bottom nav (like the mock)
              Positioned(
                left: 0,
                right: 0,
                bottom: 20, // Reduced from 70 to be closer to bottom nav
                child: Center(
                  child: DashboardToggle(
                    isCoursesMode: _isCoursesMode,
                    onToggle: (isCourses) =>
                        setState(() => _isCoursesMode = isCourses),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================== COURSES ==================

  Widget _buildCurrentCourses() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      children: const [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            'نشاطك الحالي',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.black87,
            ),
          ),
        ),
        SizedBox(height: 12),

        ProgressCourseCard(
          title: 'إدارة المشاريع لرواد الأعمال',
          imagePath: 'assets/images/cource.png',
          progress: 0.6,
          totalVideos: 20,
          watchedVideos: 14,
        ),
        ProgressCourseCard(
          title: 'أساسيات التسويق الرقمي',
          imagePath: 'assets/images/cource.png',
          progress: 0.3,
          totalVideos: 15,
          watchedVideos: 5,
          tintGreen: true,
        ),
        ProgressCourseCard(
          title: 'تطوير تطبيقات الموبايل',
          imagePath: 'assets/images/cource.png',
          progress: 0.8,
          totalVideos: 30,
          watchedVideos: 24,
        ),
      ],
    );
  }

  Widget _buildPreviousCourses() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      children: const [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            'دورات سابقة',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.black87,
            ),
          ),
        ),
        SizedBox(height: 12),

        ProgressCourseCard(
          title: 'مقدمة في ريادة الأعمال',
          imagePath: 'assets/images/cource.png',
          progress: 1.0,
          totalVideos: 10,
          watchedVideos: 10,
          isCompleted: true,
        ),
        ProgressCourseCard(
          title: 'مهارات التواصل الفعال',
          imagePath: 'assets/images/cource.png',
          progress: 1.0,
          totalVideos: 12,
          watchedVideos: 12,
          isCompleted: true,
          tintGreen: true,
        ),
      ],
    );
  }

  Widget _buildCertificates() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      children: const [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            'شهاداتي',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.black87,
            ),
          ),
        ),
        SizedBox(height: 6),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            'شهاداتك التي حصلت عليها بعد إكمال الدورات ويمكنك مشاركتها بسهولة',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              height: 1.6,
              color: _muted,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        SizedBox(height: 14),

        CertificateCard(
          title: 'إدارة الوقت بفعالية',
          date: '10 مارس 2026',
          imagePath: 'assets/images/cource.png',
        ),
        SizedBox(height: 12),
        CertificateCard(
          title: 'أساسيات المحاسبة',
          date: '15 فبراير 2026',
          imagePath: 'assets/images/cource.png',
        ),
      ],
    );
  }

  // ================== CONSULTATIONS ==================

  Widget _buildUpcomingConsultations() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      children: [
        // Month row (like mock)
        Row(
          children: [
            const Icon(Icons.chevron_left, color: Colors.black54),
            const Spacer(),
            Row(
              children: const [
                Icon(
                  Icons.calendar_month_outlined,
                  color: AppTheme.primaryColor,
                  size: 18,
                ),
                SizedBox(width: 8),
                Text(
                  'يناير',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 10),

        // "حدد يوم الحجز" title
        const Align(
          alignment: Alignment.centerRight,
          child: Text(
            'حدد يوم الحجز',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: Colors.black87,
            ),
          ),
        ),
        const SizedBox(height: 10),

        // Date chips row
        const _DatesRow(),

        const SizedBox(height: 14),

        ConsultationCard(
          consultantName: 'محمد احمد',
          topic: 'إدارة الوقت بفعالية',
          date: '13 يناير، 2026',
          time: '02:00 م',
          imagePath: 'assets/images/teacher.png',
        ),
        const SizedBox(height: 12),
        ConsultationCard(
          consultantName: 'سارة خالد',
          topic: 'استشارات مالية',
          date: '15 يناير، 2026',
          time: '10:00 ص',
          imagePath: 'assets/images/teacher.png',
        ),
      ],
    );
  }

  Widget _buildPreviousConsultations() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      children: const [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            'استشارات سابقة',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.black87,
            ),
          ),
        ),
        SizedBox(height: 12),

        ConsultationCard(
          consultantName: 'فهد العتيبي',
          topic: 'بناء العلامة التجارية',
          date: '20 ديسمبر، 2025',
          time: '11:00 ص',
          imagePath: 'assets/images/teacher.png',
          isUpcoming: false,
        ),
        SizedBox(height: 12),
        ConsultationCard(
          consultantName: 'نورة علي',
          topic: 'التخطيط الاستراتيجي',
          date: '5 ديسمبر، 2025',
          time: '04:00 م',
          imagePath: 'assets/images/teacher.png',
          isUpcoming: false,
        ),
      ],
    );
  }
}

// ======================= WIDGETS =======================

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
    // ✅ Big pill like the mock (with shadow)
    return Container(
      width: 260,
      height: 56,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF1F3),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeInOut,
            alignment: isCoursesMode
                ? Alignment
                      .centerLeft // RTL: Courses is Left
                : Alignment.centerRight, // RTL: Consultations is Right
            child: Container(
              width: 120,
              height: 56,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor,
                borderRadius: BorderRadius.circular(28),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => onToggle(false),
                  borderRadius: BorderRadius.circular(28),
                  child: Center(
                    child: Text(
                      'استشارات',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        color: !isCoursesMode
                            ? Colors
                                  .white // Consultations (Right) Active
                            : const Color(0xFF7A7F87),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () => onToggle(true),
                  borderRadius: BorderRadius.circular(28),
                  child: Center(
                    child: Text(
                      'دوراتك',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        color: isCoursesMode
                            ? Colors
                                  .white // Courses (Left) Active
                            : const Color(0xFF7A7F87),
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

class ProgressCourseCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final double progress; // 0..1
  final int totalVideos;
  final int watchedVideos;
  final bool isCompleted;
  final bool tintGreen;

  const ProgressCourseCard({
    super.key,
    required this.title,
    required this.imagePath,
    required this.progress,
    required this.totalVideos,
    required this.watchedVideos,
    this.isCompleted = false,
    this.tintGreen = false,
  });

  static const _border = Color(0xFFE6E8EC);
  static const _muted = Color(0xFF9AA0A6);

  @override
  Widget build(BuildContext context) {
    final bg = tintGreen ? const Color(0xFFEAF4EF) : Color(0xFFF7F2EC);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: tintGreen ? AppTheme.primaryColor.withOpacity(0.25) : _border,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // image right in RTL layout => put it last in Row (but we're RTL, so first appears right)
          Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  imagePath,
                  width: 84,
                  height: 84,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '$watchedVideos/$totalVideos فيديو',
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 11,
                  color: _muted,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start, // RTL draws start=right
              children: [
                Text(
                  'دورة قيد التقدم',
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 11,
                    color: _muted,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),

                // progress line
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                          backgroundColor: Colors.black.withOpacity(0.08),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppTheme.primaryColor,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),
                    Text(
                      '%${(progress * 100).round()} مكتمل',
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // bottom row
                Row(
                  children: [
                    const Spacer(),
                    SizedBox(
                      height: 30,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: AppTheme.primaryColor,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(
                            0,
                            30,
                          ), // Fix infinite width issue
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                        ),
                        child: const Text(
                          'متابعة الدورة',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ConsultationCard extends StatelessWidget {
  final String consultantName;
  final String topic;
  final String date;
  final String time;
  final String imagePath;
  final bool isUpcoming;

  const ConsultationCard({
    super.key,
    required this.consultantName,
    required this.topic,
    required this.date,
    required this.time,
    required this.imagePath,
    this.isUpcoming = true,
  });

  static const _border = Color(0xFFE6E8EC);
  static const _muted = Color(0xFF9AA0A6);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // top image area like mock
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Container(
              color: Colors.black.withOpacity(0.06),
              height: 150,
              width: double.infinity,
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 12),

          Text(
            topic,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'مع $consultantName',
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              color: _muted,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 12),
          const Divider(height: 1, color: _border),
          const SizedBox(height: 12),

          // date/time row with icons
          Row(
            children: [
              _SmallInfo(icon: Icons.hourglass_bottom_outlined, text: time),
              const Spacer(),
              _SmallInfo(icon: Icons.calendar_month_outlined, text: date),
            ],
          ),

          if (isUpcoming) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                // timer pill
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFF8B7CFF)),
                    color: Colors.white,
                  ),
                  child: const Text(
                    '02:40:1',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF8B7CFF),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                Expanded(
                  child: SizedBox(
                    height: 42,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: const Color(0xFF7B7F86),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      child: const Text(
                        'دخول الاستشارة',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _SmallInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const _SmallInfo({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: Color(0xFF7A7F87),
          ),
        ),
        const SizedBox(width: 8),
        Icon(icon, size: 18, color: AppTheme.primaryColor),
      ],
    );
  }
}

class CertificateCard extends StatelessWidget {
  final String title;
  final String date;
  final String imagePath;

  const CertificateCard({
    super.key,
    required this.title,
    required this.date,
    required this.imagePath,
  });

  static const _border = Color(0xFFE6E8EC);
  static const _muted = Color(0xFF9AA0A6);

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _muted),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(14),
              topRight: Radius.circular(14),
            ),
            child: Container(
              height: 180,
              width: double.infinity,
              color: Colors.black.withOpacity(0.06),
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'تم إكمالها بتاريخ $date',
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 12,
                    color: _muted,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 14),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.primaryColor,
                          side: const BorderSide(color: AppTheme.primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        icon: const Icon(Icons.share_outlined, size: 18),
                        label: const Text(
                          'مشاركة',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w900,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.primaryColor,
                          side: const BorderSide(color: AppTheme.primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        icon: const Icon(Icons.download_rounded, size: 18),
                        label: const Text(
                          'تحميل الشهادة',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w900,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ✅ Dates row like the mock
class _DatesRow extends StatelessWidget {
  const _DatesRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        _DayChip(day: 'السبت', date: '19'),
        SizedBox(width: 8),
        _DayChip(day: 'الأحد', date: '20', selected: true),
        SizedBox(width: 8),
        _DayChip(day: 'الاثنين', date: '21'),
        SizedBox(width: 8),
        _DayChip(day: 'الثلاثاء', date: '22'),
        SizedBox(width: 8),
        _DayChip(day: 'الأربعاء', date: '23'),
        SizedBox(width: 8),
        _DayChip(day: 'الخميس', date: '24'),
      ],
    );
  }
}

class _DayChip extends StatelessWidget {
  final String day;
  final String date;
  final bool selected;

  const _DayChip({
    required this.day,
    required this.date,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppTheme.primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE6E8EC)),
        ),
        child: Column(
          children: [
            Text(
              day,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 10,
                fontWeight: FontWeight.w800,
                color: selected ? Colors.white : const Color(0xFF8B8F97),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              date,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: selected ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ✅ Bottom Nav (UI only to match mock)
