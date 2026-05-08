import 'package:flutter/material.dart';

class MathCoursesPage extends StatelessWidget {
  const MathCoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final sidePadding = _clamp(width * 0.04, 14, 18);

    final courses = <MathCourse>[
      MathCourse(
        category: 'رياضيات',
        title: 'مقدمة في تصميم واجهة المستخدم',
        subtitle:
            'تعلّم أساسيات تصميم واجهات المستخدم الحديثة مع التركيز على تجربة المستخدم',
        duration: '12:45',
        rating: '4.9',
        students: '1,240',
        teacher: 'أحمد محمد',
        teacherTag: 'رياضيات',
        price: '450',
        oldPrice: '600',
        badge: 'منشور',
        badgeColor: const Color(0xFF12B686),
        teacherColor: const Color(0xFF4D59FF),
        imageUrl:
            'https://images.unsplash.com/photo-1509228468518-180dd4864904?q=80&w=1200&auto=format&fit=crop',
      ),
      MathCourse(
        category: 'رياضيات',
        title: 'المتقدم - المعادلات والمتباينات',
        subtitle:
            'تعمّق في حل المعادلات الخطية والتربيعية مع تطبيقات عملية وأساليب مبسطة',
        duration: '18:30',
        rating: '5',
        students: '2,150',
        teacher: 'سارة أحمد',
        teacherTag: 'رياضيات',
        price: '500',
        oldPrice: '750',
        badge: null,
        badgeColor: const Color(0xFF12B686),
        teacherColor: const Color(0xFF4D59FF),
        imageUrl:
            'https://images.unsplash.com/photo-1635070041078-e363dbe005cb?q=80&w=1200&auto=format&fit=crop',
      ),
      MathCourse(
        category: 'رياضيات',
        title: 'الهندسة التحليلية والإحداثيات',
        subtitle:
            'استكشف المستوى الديكارتي والدوائر والمقاطع المخروطية بطريقة عملية وسلسة',
        duration: '15:20',
        rating: '4.8',
        students: '980',
        teacher: 'محمود عبدالمنعم',
        teacherTag: 'رياضيات',
        price: '420',
        oldPrice: '550',
        badge: 'جديد',
        badgeColor: const Color(0xFF4F8BFF),
        teacherColor: const Color(0xFF4D59FF),
        imageUrl:
            'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?q=80&w=1200&auto=format&fit=crop',
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F4),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(sidePadding, 18, sidePadding, 24),
          children: [
            const _CoursesHeader(),
            const SizedBox(height: 18),
            ...List.generate(
              courses.length,
              (index) => Padding(
                padding: EdgeInsets.only(
                  bottom: index == courses.length - 1 ? 0 : 18,
                ),
                child: CourseCard(course: courses[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CoursesHeader extends StatelessWidget {
  const _CoursesHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      textDirection: TextDirection.ltr,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(999),
            boxShadow: const [
              BoxShadow(
                color: Color(0x12000000),
                blurRadius: 12,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: const [
              Icon(
                Icons.menu_book_outlined,
                color: Color(0xFF5B56F6),
                size: 18,
              ),
              SizedBox(width: 5),
              Text(
                '3 كورس',
                style: TextStyle(
                  color: Color(0xFF171A2C),
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        const Text(
          'كورسات الرياضيات',
          textAlign: TextAlign.right,
          style: TextStyle(
            color: Color(0xFF171A2C),
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}

class CourseCard extends StatelessWidget {
  final MathCourse course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final titleSize = _clamp(width * 0.065, 18, 21);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          _CourseImageSection(course: course),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  course.title,
                  textAlign: TextAlign.right,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: const Color(0xFF3E73FF),
                    fontWeight: FontWeight.w900,
                    fontSize: titleSize,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  course.subtitle,
                  textAlign: TextAlign.right,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF6A7083),
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                _MetaRow(course: course),
                const SizedBox(height: 14),
                Divider(color: Colors.black.withOpacity(.08), height: 1),
                const SizedBox(height: 14),
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    Expanded(
                      child: _ActionButton(
                        title: 'شراء الآن',
                        icon: Icons.shopping_cart_outlined,
                        background: const Color(0xFF08B692),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _ActionButton(
                        title: 'عرض التفاصيل',
                        icon: Icons.play_arrow_rounded,
                        background: const LinearGradient(
                          colors: [Color(0xFF3984FF), Color(0xFF5A3DF5)],
                          begin: Alignment.centerRight,
                          end: Alignment.centerLeft,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            height: 4,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF2E7DFF), Color(0xFF5B3FF5)],
                begin: Alignment.centerRight,
                end: Alignment.centerLeft,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
          ),
        ],
      ),
    );
  }
}

class _CourseImageSection extends StatelessWidget {
  final MathCourse course;

  const _CourseImageSection({required this.course});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 205,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: Image.network(
              course.imageUrl,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                return Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF333333), Color(0xFF111111)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: Colors.white70,
                      size: 36,
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned(
            top: 14,
            left: 14,
            child: _whiteCircleIcon(Icons.favorite_border_rounded),
          ),
          Positioned(
            top: 14,
            right: 14,
            child: _WhiteTag(text: course.category),
          ),
          if (course.badge != null)
            Positioned(
              bottom: 18,
              right: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: course.badgeColor,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: [
                    BoxShadow(
                      color: course.badgeColor.withOpacity(.30),
                      blurRadius: 12,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Text(
                  course.badge!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          Positioned(
            bottom: 14,
            left: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.92),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Text(
                    course.oldPrice,
                    style: const TextStyle(
                      color: Color(0xFF9AA1B4),
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    course.price,
                    style: const TextStyle(
                      color: Color(0xFF3E73FF),
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'ج.م',
                    style: TextStyle(
                      color: Color(0xFF7F869A),
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _whiteCircleIcon(IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Icon(icon, color: const Color(0xFF757A8A), size: 22),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final MathCourse course;

  const _MetaRow({required this.course});

  @override
  Widget build(BuildContext context) {
    return Row(
      textDirection: TextDirection.rtl,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF2E7DFF), Color(0xFF5B3FF5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1A4D5DF2),
                blurRadius: 14,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            Icons.emoji_events_rounded,
            color: Color(0xFFFFC94D),
            size: 22,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                course.teacher,
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF171A2C),
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                course.teacherTag,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  color: Color(0xFF3E73FF),
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        _metaWithIcon(
          value: course.students,
          icon: Icons.remove_red_eye_outlined,
          color: const Color(0xFF2E7DFF),
        ),
        const SizedBox(width: 12),
        _metaWithIcon(
          value: course.rating,
          icon: Icons.star_rounded,
          color: const Color(0xFFFFA400),
        ),
        const SizedBox(width: 12),
        _metaWithIcon(
          value: course.duration,
          icon: Icons.access_time_rounded,
          color: const Color(0xFF8D4CFF),
        ),
        const SizedBox(width: 12),
        _metaWithIcon(
          value: '5',
          icon: Icons.menu_book_outlined,
          color: const Color(0xFF08B692),
        ),
      ],
    );
  }

  Widget _metaWithIcon({
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 4),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF171A2C),
            fontWeight: FontWeight.w900,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String title;
  final dynamic background;
  final IconData icon;

  const _ActionButton({
    required this.title,
    required this.background,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final BoxDecoration decoration;
    if (background is LinearGradient) {
      decoration = BoxDecoration(
        gradient: background as LinearGradient,
        borderRadius: BorderRadius.circular(999),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14354BF5),
            blurRadius: 14,
            offset: Offset(0, 8),
          ),
        ],
      );
    } else {
      decoration = BoxDecoration(
        color: background as Color,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: (background as Color).withOpacity(.28),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      );
    }

    return Container(
      height: 54,
      decoration: decoration,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        textDirection: TextDirection.rtl,
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

class _WhiteTag extends StatelessWidget {
  final String text;

  const _WhiteTag({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(999)),
        boxShadow: [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF4C67FF),
          fontWeight: FontWeight.w900,
          fontSize: 13,
        ),
      ),
    );
  }
}

class MathCourse {
  final String category;
  final String title;
  final String subtitle;
  final String duration;
  final String rating;
  final String students;
  final String teacher;
  final String teacherTag;
  final String price;
  final String oldPrice;
  final String? badge;
  final Color badgeColor;
  final Color teacherColor;
  final String imageUrl;

  MathCourse({
    required this.category,
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.rating,
    required this.students,
    required this.teacher,
    required this.teacherTag,
    required this.price,
    required this.oldPrice,
    required this.badge,
    required this.badgeColor,
    required this.teacherColor,
    required this.imageUrl,
  });
}

double _clamp(double value, double min, double max) {
  return value.clamp(min, max).toDouble();
}
