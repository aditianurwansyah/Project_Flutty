// screens/home_screen.dart
import 'package:flutter/material.dart';
import '../models/course.dart';
import '../widgets/course_card.dart';

class HomeScreen extends StatelessWidget {
  final List<Course> featuredCourses = [
    // Data dummy courses
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner
            Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.blueAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.school, size: 60, color: Colors.white),
                    SizedBox(height: 10),
                    Text(
                      'Belajar dengan Simulasi',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Read to be Ready!',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // Categories
            Text(
              'Kategori',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Container(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildCategoryCard(
                    context,
                    'Fisika',
                    Icons.science,
                    Colors.blue,
                  ),
                  _buildCategoryCard(
                    context,
                    'Kimia',
                    Icons.biotech,
                    Colors.green,
                  ),
                  _buildCategoryCard(
                    context,
                    'Biologi',
                    Icons.nature,
                    Colors.orange,
                  ),
                  _buildCategoryCard(
                    context,
                    'Matematika',
                    Icons.calculate,
                    Colors.purple,
                  ),
                ],
              ),
            ),

            SizedBox(height: 24),

            // Featured Courses
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Rekomendasi',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.courseList);
                  },
                  child: Text('Lihat Semua'),
                ),
              ],
            ),
            SizedBox(height: 12),

            // Course Grid
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: featuredCourses.length,
              itemBuilder: (context, index) {
                return CourseCard(
                  course: featuredCourses[index],
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.courseDetail,
                      arguments: featuredCourses[index],
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.courseList,
          arguments: {'category': title},
        );
      },
      child: Container(
        width: 120,
        margin: EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
