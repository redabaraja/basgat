import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    context.push('/register', extra: _phoneController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start, // Arabic alignment start (Right)
            children: [
              const SizedBox(height: 60), // Top spacing
              // Headings
              const Text(
                'أهلاً بك في باسقات للأعمال',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'سجل دخولك للوصول إلى دوراتك، استشاراتك، وكل ما يدعم رحلة نمو مشروعك.',
                style: TextStyle(
                  fontSize: 15,
                  color: AppTheme.textPrimary,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 48),

              // Phone Label
              // const Text(
              //   'رقم الجوال',
              //   style: TextStyle(
              //     fontSize: 14,
              //     fontWeight: FontWeight.bold,
              //     color: AppTheme.textPrimary,
              //   ),
              // ),
              const SizedBox(height: 8),

              // Phone Input Field (Custom Styled to match Figma exactly)
              Directionality(
                textDirection:
                    TextDirection.ltr, // Input direction LTR for phone
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: const Color(0xFFE5E7EB),
                      width: 1,
                    ),
                  ),
                  child: TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppTheme.textPrimary,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      hintText: 'رقم الجوال',
                      hintTextDirection: TextDirection.rtl,
                      hintStyle: TextStyle(
                        color: Colors.grey[400],
                        fontWeight: FontWeight.normal,
                      ),
                      prefixIcon: IntrinsicWidth(
                        child: Row(
                          children: [
                            const SizedBox(width: 16),
                            Image.network(
                              'https://flagcdn.com/w40/sa.png', // Saudi Flag
                              width: 24,
                              height: 16,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.flag, size: 20),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              '+966',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textPrimary,
                                fontSize: 16,
                              ),
                            ),
                            const Icon(
                              Icons.keyboard_arrow_down,
                              color: Colors.grey,
                              size: 20,
                            ), // Chevron
                            const SizedBox(width: 8),
                            Container(
                              width: 1,
                              height: 24,
                              color: Colors.grey[300], // Divider
                            ),
                            const SizedBox(width: 12),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),
              // Instructional text (New from Figma inspection)
              Text(
                'رمز التحقق سيصلك على جوالك خلال ثوانٍ',
                style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                textAlign: TextAlign.right,
              ),

              const Spacer(),

              // Bottom Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(48),
                    ),
                  ),
                  onPressed: _onLoginPressed,
                  child: const Text('إنشاء حساب'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
