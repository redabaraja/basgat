import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF9FAFB),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Text(
            'المفضلة',
            style: TextStyle(
              color: Colors.black,
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'لا توجد عناصر مفضلة بعد',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 16,
              color: AppTheme.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
