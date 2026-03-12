import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class RateConsultantScreen extends StatefulWidget {
  const RateConsultantScreen({super.key});

  @override
  State<RateConsultantScreen> createState() => _RateConsultantScreenState();
}

class _RateConsultantScreenState extends State<RateConsultantScreen> {
  int _rating = 3;
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submit() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('تم إرسال التقييم')));
    context.pop();
  }

  static const _divider = Color(0xFFE6E8EC);
  static const _muted = Color(0xFFB8BDC6);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,

        body: SafeArea(
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => context.pop(),
                      icon: const Icon(Icons.chevron_left, size: 26),
                      splashRadius: 22,
                    ),
                    const Spacer(),
                    const Text(
                      'تقييم المستشار',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
              const Divider(height: 1, color: _divider),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(18, 22, 18, 0),
                  child: Column(
                    children: [
                      const SizedBox(height: 16),

                      // Avatar
                      Container(
                        width: 92,
                        height: 92,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey.shade200,
                          image: const DecorationImage(
                            image: AssetImage('assets/images/teacher.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      const Text(
                        'ساعدنا في تحسين جودة خدماتنا من خلال تقييمك لأداء\nالمستشار بعد انتهاء الجلسة.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12,
                          height: 1.8,
                          fontWeight: FontWeight.w700,
                          color: _muted,
                        ),
                      ),
                      const SizedBox(height: 20),

                      _StarRating(
                        value: _rating,
                        onChanged: (v) => setState(() => _rating = v),
                      ),

                      const SizedBox(height: 20),

                      const Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'رأيك يهمنا',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      Container(
                        // height: 56,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: _divider),
                        ),
                        child: TextField(
                          controller: _commentController,
                          textAlign: TextAlign.right,
                          keyboardType: TextInputType.multiline,
                          maxLines: 6,
                          minLines: 4,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            hintText: 'قم بكتابة تعليقك للمستشار',
                            hintStyle: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: _muted,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      InkWell(
                        onTap: () => context.pop(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text(
                                'التقييم لاحقاً',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(
                                Icons.arrow_back,
                                size: 18,
                                color: AppTheme.primaryColor,
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),

              // ✅ زر إرسال التقييم
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: AppTheme.primaryColor,
                        shape: const StadiumBorder(),
                      ),
                      child: const Text(
                        'إرسال التقييم',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),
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

class _StarRating extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;

  const _StarRating({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final starIndex = i + 1;
        final isFilled = starIndex <= value;
        return IconButton(
          onPressed: () => onChanged(starIndex),
          splashRadius: 18,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
          icon: Icon(
            Icons.star,
            size: 34,
            color: isFilled ? const Color(0xFFFFC107) : const Color(0xFFD6D9DE),
          ),
        );
      }),
    );
  }
}
