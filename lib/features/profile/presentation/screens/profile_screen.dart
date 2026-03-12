import 'package:basgat/features/profile/presentation/screens/contactus.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'حسابي',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
              fontSize: 18,
            ),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader('حسابي'),
              const SizedBox(height: 16),
              _buildMenuItem(
                icon: Icons.person_outline,
                text: 'البيانات الشخصية',
                onTap: () {
                  context.push('/personal-info');
                },
              ),
              _buildMenuItem(
                icon: Icons.phone_iphone,
                text: 'تغيير رقم الهاتف',
                onTap: () {
                  context.push('/update-phone');
                },
              ),
              _buildMenuItem(
                icon: Icons.notifications_none,
                text: 'إعدادات الإشعارات',
                onTap: () {},
              ),

              const SizedBox(height: 32),

              _buildSectionHeader('الدعم'),
              const SizedBox(height: 16),
              _buildMenuItem(
                icon: Icons.headset_mic_outlined,
                text: 'تواصل معنا',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ContactUsScreen(),
                    ),
                  );
                },
              ),
              _buildMenuItem(
                icon: Icons.help_outline,
                text: 'مركز المساعدة',
                onTap: () {},
              ),

              const SizedBox(height: 48),

              Center(
                child: TextButton(
                  onPressed: () {
                    // Logout logic
                    context.go('/login');
                  },
                  child: const Text(
                    'تسجيل الخروج',
                    style: TextStyle(
                      color: Colors.red,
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
    );
  }

  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.arrow_back_ios, size: 16, color: Colors.grey),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              fontFamily: 'Cairo',
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 16),
          Icon(icon, color: Colors.black54),
        ],
      ),
    );
  }
}
