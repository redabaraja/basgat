import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class PaymentSummaryScreen extends StatelessWidget {
  const PaymentSummaryScreen({super.key});

  static const _bg = Color(0xFFF5F5F5);
  static const _card = Colors.white;
  static const _divider = Color(0xFFE6E8EC);
  static const _muted = Color(0xFF9AA0A6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: Directionality(
        textDirection: TextDirection.ltr,
        child: SafeArea(
          child: Column(
            children: [
              // ✅ Top Bar (مثل الصورة)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 10), // balance for right icon

                    const Spacer(),
                    const Text(
                      'الدفع',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.black87,
                      ),
                    ),
                    const Spacer(),
                    // right chevron
                    IconButton(
                      onPressed: () => context.pop(),
                      icon: const Icon(
                        Icons.chevron_right,
                        size: 28,
                        color: Colors.black87,
                      ),
                      splashRadius: 22,
                    ),
                    const SizedBox(width: 10), // balance for right icon
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ✅ عنوان القسم
                      const Center(
                        child: Text(
                          'تفاصيل الاستشارة',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // ✅ Card: تفاصيل الاستشارة (Grid 2x2 + سطر نوع الجلسة)
                      Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: _InfoItem(
                                  icon: Icons.timer_outlined,
                                  text: '45 دقيقة',
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _InfoItem(
                                  icon: Icons.calendar_today_outlined,
                                  text: 'جلسة واحدة',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: _InfoItem(
                                  icon: Icons.hourglass_bottom_outlined,
                                  text: '02:00 م',
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _InfoItem(
                                  icon: Icons.event_available_outlined,
                                  text: '13 يناير، 2026',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          const Divider(color: _divider, height: 1),
                          const SizedBox(height: 12),
                          _SingleLine(
                            icon: Icons.videocam_outlined,
                            text: 'نوع الجلسة: مكالمة فيديو',
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // ✅ Card: كود الخصم + زر تطبيق (disabled like الصورة)
                      Row(
                        children: [
                          // زر تطبيق يسار
                          Container(
                            height: 40,
                            width: 110,
                            decoration: BoxDecoration(
                              color: Color(0xFFE3E5E5),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                'تطبيق',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'Cairo',
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),

                          // حقل كود الخصم
                          Expanded(
                            child: Container(
                              height: 44,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: _divider),
                              ),
                              child: Row(
                                children: const [
                                  Icon(
                                    Icons.local_offer_outlined,
                                    color: _muted,
                                    size: 20,
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'كود الخصم',
                                      textAlign: TextAlign.right,
                                      style: TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 14,
                                        color: _muted,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // ✅ طرق الدفع
                      _SectionHeader(
                        title: 'طرق الدفع',
                        actionText: 'تغيير',
                        onAction: () {},
                      ),
                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/mada.png', height: 25),
                          const SizedBox(width: 16),
                          Image.asset('assets/images/visa.png', height: 25),
                          const SizedBox(width: 16),
                          Image.asset(
                            'assets/images/Mastercard.png',
                            height: 25,
                          ),
                          const SizedBox(width: 16),
                          Image.asset('assets/images/ApplePay.png', height: 25),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // ✅ تفاصيل الدفع
                      const Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'تفاصيل الدفع',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      Column(
                        children: const [
                          _CostRow(label: 'التكلفة', value: '97.00 ريال'),
                          SizedBox(height: 10),
                          _CostRow(label: 'الخصم', value: '19.99 ريال'),
                          SizedBox(height: 10),
                          _CostRow(label: 'الضريبة', value: '4.00 ريال'),
                          SizedBox(height: 14),
                          Divider(color: _divider, height: 1),
                          SizedBox(height: 14),
                          _CostRow(
                            label: 'المجموع',
                            value: '120.00 ريال',
                            isTotal: true,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // ✅ Bottom Pay Button (مثل الصورة: زر أخضر دائري + سهم يسار)
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
          child: SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed: () => context.push('/card-details'),
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Text(
                    'دفع 120.00 ريال',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ======================= UI Parts =======================

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String actionText;
  final VoidCallback onAction;

  const _SectionHeader({
    required this.title,
    required this.actionText,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TextButton(
          onPressed: onAction,
          style: TextButton.styleFrom(foregroundColor: const Color(0xFF9AA0A6)),
          child: const Text(
            'تغيير',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const Spacer(),
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: AppTheme.primaryColor,
          ),
        ),
      ],
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          text,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontSize: 13,
            color: Color(0xFF8B8F97),
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: 10),
        Icon(icon, size: 20, color: const Color(0xFF8B8F97)),
      ],
    );
  }
}

class _SingleLine extends StatelessWidget {
  final IconData icon;
  final String text;

  const _SingleLine({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          text,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontSize: 13,
            color: Color(0xFF8B8F97),
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: 10),
        Icon(icon, size: 20, color: const Color(0xFF8B8F97)),
      ],
    );
  }
}

class _PayLogo extends StatelessWidget {
  final String text;
  const _PayLogo({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 26,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE6E8EC)),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 11,
          fontWeight: FontWeight.w900,
          color: Color(0xFF111827),
        ),
      ),
    );
  }
}

class _CostRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const _CostRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    final labelStyle = TextStyle(
      fontFamily: 'Cairo',
      fontSize: isTotal ? 16 : 14,
      fontWeight: isTotal ? FontWeight.w900 : FontWeight.w700,
      color: isTotal ? AppTheme.primaryColor : const Color(0xFF111827),
    );

    final valueStyle = TextStyle(
      fontFamily: 'Cairo',
      fontSize: isTotal ? 16 : 14,
      fontWeight: isTotal ? FontWeight.w900 : FontWeight.w700,
      color: isTotal ? AppTheme.primaryColor : const Color(0xFF111827),
    );

    return Row(
      children: [
        Text(value, style: valueStyle),
        const Spacer(),
        Text(label, style: labelStyle),
      ],
    );
  }
}
