import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const _green = Color(0xFF1F5B4A); // قريب من اللون بالصورة
  static const _divider = Color(0xFFE5E7EB);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          title: const Text(
            'الإشعارات',
            style: TextStyle(
              color: Colors.black,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Column(
          children: [
            const SizedBox(height: 6),
            const Divider(height: 1, color: _divider),

            // عنصر 1
            _NotificationSection(
              title: 'تذكير استشارة',
              body: const _NotificationBody(
                lines: [
                  'جلسة الاستشارة تبدأ بعد 30 دقيقة، نتمنى',
                  'لك جلسة موفقة',
                ],
                linkLabel: 'رابط الجلسة',
                linkUrl: 'https://mkkkn.typeform.com/\n to/EQHhwMJE',
              ),
            ),

            const Divider(height: 1, color: _divider),

            // عنصر 2 (فارغ مثل الصورة)
            const _NotificationSection(
              title: 'شهادة جاهزة',
              body: SizedBox(height: 0),
              initiallyExpanded: false,
            ),

            const Divider(height: 1, color: _divider),
          ],
        ),
      ),
    );
  }
}

class _NotificationSection extends StatelessWidget {
  final String title;
  final Widget body;
  final bool initiallyExpanded;

  const _NotificationSection({
    required this.title,
    required this.body,
    this.initiallyExpanded = true,
  });

  static const _green = Color(0xFF1F5B4A);

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent, // يمنع خطوط داخل ExpansionTile
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        tilePadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        childrenPadding: const EdgeInsets.only(
          left: 18,
          right: 18,
          bottom: 16,
          top: 6,
        ),

        // أيقونة الجرس (يمين)
        leading: const Icon(Icons.notifications_none, color: Colors.black54),

        // العنوان الأخضر
        title: Text(
          title,
          style: const TextStyle(
            color: _green,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),

        // سهم للأسفل (يسار في RTL)
        trailing: const Icon(Icons.keyboard_arrow_down, color: Colors.black54),

        children: [body],
      ),
    );
  }
}

class _NotificationBody extends StatelessWidget {
  final List<String> lines;
  final String linkLabel;
  final String linkUrl;

  const _NotificationBody({
    required this.lines,
    required this.linkLabel,
    required this.linkUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        for (final line in lines) ...[
          Text(
            '“$line”',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              height: 1.6,
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        const SizedBox(height: 10),

        Text(
          linkLabel,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),

        Text(
          linkUrl,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 18,
            color: Color(0xFF3B82F6), // أزرق مثل الرابط
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
