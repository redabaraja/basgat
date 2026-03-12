import 'package:flutter/material.dart';

import '../../../../core/widgets/sort_sheet.dart';
import '../widgets/category_chip.dart';
import '../widgets/consultant_card.dart';

class ConsultationsScreen extends StatefulWidget {
  const ConsultationsScreen({super.key});

  @override
  State<ConsultationsScreen> createState() => _ConsultationsScreenState();
}

class _ConsultationsScreenState extends State<ConsultationsScreen> {
  int _selectedCategoryIndex = 0;
  final List<String> _categories = [
    'الكل',
    'استراتيجية ونمو',
    'مالية',
    'موارد بشرية',
    'تقنية',
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
              size: 20,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      hintText: 'ابحث عن مستشار أو دورة',
                      hintStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.search, color: Colors.grey, size: 20),
              ],
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Filter Row
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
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
                            Icon(
                              Icons.keyboard_arrow_down,
                              size: 16,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'ترتيب',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Text(
                      '20 مستشاراً',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              // Categories
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                reverse: true, // RTL scrolling
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: List.generate(_categories.length, (index) {
                    return CategoryChip(
                      label: _categories[index],
                      isSelected: _selectedCategoryIndex == index,
                      onTap: () {
                        setState(() {
                          _selectedCategoryIndex = index;
                        });
                      },
                    );
                  }),
                ),
              ),
              const SizedBox(height: 16),

              // Section Title
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  'مستشارين تم حجزهم مؤخراً',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ),

              // List
              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  ConsultantCard(
                    name: 'نور الدين',
                    role: 'مستشار أعمال',
                    rating: '4.9',
                    price: '150 ريال',
                    imagePath: 'assets/images/teacher.png',
                    onTap: () {},
                  ),
                  ConsultantCard(
                    name: 'أحمد علي',
                    role: 'مستشار مالي',
                    rating: '4.8',
                    price: '200 ريال',
                    imagePath: 'assets/images/teacher.png',
                    onTap: () {},
                  ),
                  ConsultantCard(
                    name: 'سارة محمد',
                    role: 'مستشار موارد بشرية',
                    rating: '4.9',
                    price: '180 ريال',
                    imagePath: 'assets/images/teacher.png',
                    onTap: () {},
                  ),
                  ConsultantCard(
                    name: 'خالد عمر',
                    role: 'مستشار تقني',
                    rating: '4.7',
                    price: '250 ريال',
                    imagePath: 'assets/images/teacher.png',
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Section Title
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  'مستشارين   ',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ),

              // List
              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  ConsultantCard(
                    name: 'نور الدين',
                    role: 'مستشار أعمال',
                    rating: '4.9',
                    price: '150 ريال',
                    imagePath: 'assets/images/teacher.png',
                    onTap: () {},
                  ),
                  ConsultantCard(
                    name: 'أحمد علي',
                    role: 'مستشار مالي',
                    rating: '4.8',
                    price: '200 ريال',
                    imagePath: 'assets/images/teacher.png',
                    onTap: () {},
                  ),
                  ConsultantCard(
                    name: 'سارة محمد',
                    role: 'مستشار موارد بشرية',
                    rating: '4.9',
                    price: '180 ريال',
                    imagePath: 'assets/images/teacher.png',
                    onTap: () {},
                  ),
                  ConsultantCard(
                    name: 'خالد عمر',
                    role: 'مستشار تقني',
                    rating: '4.7',
                    price: '250 ريال',
                    imagePath: 'assets/images/teacher.png',
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
