import 'package:flutter/material.dart';

class CoursesListScreen2 extends StatelessWidget {
  const CoursesListScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      CourseItem(
        title: 'أساسيات التخطيط للمشاريع',
        students: 20,
        videos: 20,
        image: 'assets/images/cource.png',
      ),
      CourseItem(
        title: 'أساسيات التخطيط للمشاريع',
        students: 20,
        videos: 20,
        image: 'assets/images/cource.png',
      ),
      CourseItem(
        title: 'أساسيات التخطيط للمشاريع',
        students: 20,
        videos: 20,
        image: 'assets/images/cource.png',
      ),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        color: const Color(0xFFF6F7F9),
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          // padding: const EdgeInsets.all(16),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            return CourseListTile(item: items[index]);
          },
        ),
      ),
    );
  }
}

class CourseItem {
  final String title;
  final int students;
  final int videos;
  final String image;

  CourseItem({
    required this.title,
    required this.students,
    required this.videos,
    required this.image,
  });
}

class CourseListTile extends StatelessWidget {
  final CourseItem item;

  const CourseListTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // TEXTS (left in RTL)
          ClipRRect(
            // borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              item.image,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.group_outlined,
                      size: 12,
                      color: Color(0xFF94A3B8),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${item.students} مسجل',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(width: 10),
                    const Icon(
                      Icons.ondemand_video_outlined,
                      size: 12,
                      color: Color(0xFF94A3B8),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${item.videos} فيديو',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(
                      Icons.access_time_outlined,
                      size: 12,
                      color: Color(0xFF94A3B8),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${item.videos} ساعة',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'أحمد سالم',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
          ),

          // IMAGE (right)
        ],
      ),
    );
  }
}
