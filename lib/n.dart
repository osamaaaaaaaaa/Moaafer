import 'package:flutter/material.dart';

class M3aferHomeBody extends StatelessWidget {
  const M3aferHomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final sidePadding = _clamp(width * 0.04, 14, 18);

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(sidePadding, 14, sidePadding, 130),
      children: [
        const _WelcomeStrip(),
        const SizedBox(height: 14),
        const _HeroCard(),
        const SizedBox(height: 18),
        _sectionTitle('جدول المواعيد', showAll: false),
        const SizedBox(height: 10),
        const _ScheduleCard(),
        const SizedBox(height: 18),
        _sectionTitle('العروض والإعلانات'),
        const SizedBox(height: 10),
        const _OffersCard(),
        const SizedBox(height: 18),
        _sectionTitle('الأقسام الدراسية'),
        const SizedBox(height: 10),
        const _DepartmentsSection(),
        const SizedBox(height: 18),
        _sectionTitle('المميز ✨'),
        const SizedBox(height: 10),
        const _FeaturedCoursesSection(),
        const SizedBox(height: 18),
        _sectionTitle('محاضرون متميزين 👨‍🏫', showAll: false),
        const SizedBox(height: 10),
        const _InstructorsSection(),
        const SizedBox(height: 18),
        _sectionTitle('آراء الطلاب', showAll: false),
        const SizedBox(height: 10),
        const _StudentsOpinionsSection(),
        const SizedBox(height: 18),
        _sectionTitle('مواعيدك اليومية', showAll: false),
        const SizedBox(height: 10),
        const _DailyTasksCard(),
        const SizedBox(height: 18),
        _sectionTitle('نشاطاتك الأخيرة', showAll: false),
        const SizedBox(height: 10),
        const _LatestActivitiesCard(),
        const SizedBox(height: 18),
        _sectionTitle('إنجازاتك الأخيرة', showAll: false),
        const SizedBox(height: 10),
        const _AchievementsGrid(),
        const SizedBox(height: 18),
        _sectionTitle('إحصائياتك السريعة'),
        const SizedBox(height: 10),
        const _QuickStatsSection(),
        const SizedBox(height: 18),
        _sectionTitle('تقدمك الدراسي', showAll: false),
        const SizedBox(height: 10),
        const _ProgressCard(),
      ],
    );
  }

  Widget _sectionTitle(String title, {bool showAll = true}) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: Color(0xFF171A2C),
            ),
          ),
        ),
        if (showAll)
          const Text(
            'عرض الكل +',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: Color(0xFF5A56F2),
            ),
          ),
      ],
    );
  }
}

class _WelcomeStrip extends StatelessWidget {
  const _WelcomeStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2E65FF), Color(0xFF24C1F0)],
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 14,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.18),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.waving_hand_rounded, color: Colors.amber),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'مساء الخير 👋',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'مستعد تبدأ جلسة تعليمية جديدة اليوم؟',
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFFF7A2D).withOpacity(.18),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.rocket_launch_rounded,
              color: Color(0xFFFFA92A),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final titleSize = _clamp(width * 0.10, 32, 42);

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 30, 18, 30),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF5B56F6),
            Color(0xFF4A5AFA),
            Color(0xFF1EC8C7),
            Color(0xFF24D39A),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: .10,
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Icon(
                  Icons.school_rounded,
                  size: width * 0.52,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const SizedBox(height: 6),
              Center(
                child: Text(
                  'معافر 🎓',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: titleSize,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'رحلتك نحو التميز الأكاديمي تبدأ هنا',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const _HeroStatChip(
                value: '+500',
                label: 'دورة تدريبية',
                icon: Icons.ondemand_video_outlined,
              ),
              const SizedBox(height: 12),
              const _HeroStatChip(
                value: '+50',
                label: 'جامعة معتمدة',
                icon: Icons.school_outlined,
              ),
              const SizedBox(height: 12),
              const _HeroStatChip(
                value: '+10K',
                label: 'طالب متفوق',
                icon: Icons.emoji_events_outlined,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroStatChip extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _HeroStatChip({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        width: 150,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.22),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withOpacity(.16)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x12000000),
              blurRadius: 14,
              offset: Offset(0, 7),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 19),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 28,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.white.withOpacity(.92),
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  const _ScheduleCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 195,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFF7F7F8), Color(0xFFEFEFF1)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: CustomPaint(painter: _CalendarPainter()),
              ),
            ),
          ),
          Positioned(
            top: 14,
            right: 16,
            child: Row(
              children: [
                Text(
                  'جدول المواعيد',
                  style: TextStyle(
                    color: const Color(0xFF171A2C),
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.calendar_month_rounded,
                  color: Colors.red.shade300,
                  size: 18,
                ),
              ],
            ),
          ),
          Positioned(
            left: 6,
            top: 52,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF1CCB52),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x22000000),
                        blurRadius: 14,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Icon(Icons.wallet, color: Colors.white, size: 30),
                ),
                Positioned(
                  top: -2,
                  right: -1,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF3C4C),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CalendarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFF6F6F7), Color(0xFFF1F1F3)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bg);

    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    final numbers = ['02', '03', '04', '10', '11', '13', '21'];
    final positions = [
      const Offset(45, 118),
      const Offset(110, 95),
      const Offset(175, 85),
      const Offset(120, 140),
      const Offset(190, 155),
      const Offset(235, 120),
      const Offset(82, 70),
    ];

    for (int i = 0; i < numbers.length; i++) {
      textPainter.text = TextSpan(
        text: numbers[i],
        style: TextStyle(
          color: Colors.black.withOpacity(.80),
          fontSize: i == 1 ? 30 : 20,
          fontWeight: FontWeight.w800,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, positions[i]);
    }

    final black = Paint()..color = Colors.black;
    final path = Path()
      ..moveTo(0, size.height * 0.76)
      ..lineTo(size.width * 0.15, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, black);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _OffersCard extends StatelessWidget {
  const _OffersCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [Color(0xFF23C9A8), Color(0xFF2DC672)],
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x15000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.22),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'ورشة مجانية للمهتمين بالبرمجة',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 21,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'سجّل الآن لتتعرف على أفضل طرق الدخول إلى عالم البرمجة',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Colors.white.withOpacity(.95),
              fontWeight: FontWeight.w600,
              fontSize: 12.5,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.18),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              'سجل الآن',
              style: TextStyle(
                color: Colors.white.withOpacity(.98),
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DepartmentsSection extends StatelessWidget {
  const _DepartmentsSection();

  @override
  Widget build(BuildContext context) {
    final items = [
      ('علوم البيانات', Icons.analytics_outlined, const Color(0xFFEEE8FF)),
      ('التسويق الإلكتروني', Icons.campaign_outlined, const Color(0xFFE8F7EF)),
      ('البرمجة والتقنية', Icons.code_rounded, const Color(0xFFF5F1FF)),
    ];

    return SizedBox(
      height: 118,
      child: ListView.separated(
        reverse: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) => _DepartmentCard(
          title: items[i].$1,
          icon: items[i].$2,
          bg: items[i].$3,
        ),
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemCount: items.length,
      ),
    );
  }
}

class _DepartmentCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color bg;

  const _DepartmentCard({
    required this.title,
    required this.icon,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 122,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: const Color(0xFF6B64F8), size: 22),
          ),
          const Spacer(),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
            style: const TextStyle(
              color: Color(0xFF171A2C),
              fontWeight: FontWeight.w800,
              fontSize: 12.5,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '8 أقسام',
            style: TextStyle(
              color: Colors.black.withOpacity(.42),
              fontWeight: FontWeight.w700,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedCoursesSection extends StatelessWidget {
  const _FeaturedCoursesSection();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 246,
      child: ListView.separated(
        reverse: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) => _CourseCard(index: i),
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: 2,
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  final int index;

  const _CourseCard({required this.index});

  @override
  Widget build(BuildContext context) {
    final prices = ['450', '480'];
    final titles = ['فن تصميم واجهة المستخدم', 'ابدأ الكود من الصفر'];
    final teachers = ['أحمد سالم', 'أحمد محمد'];

    return Container(
      width: 210,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Stack(
            children: [
              Container(
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(22),
                  ),
                  gradient: LinearGradient(
                    colors: index == 0
                        ? [const Color(0xFF2B65FF), const Color(0xFF23D0C8)]
                        : [const Color(0xFF695BFA), const Color(0xFF9C8EFF)],
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                  ),
                ),
                alignment: Alignment.center,
                child: Icon(
                  index == 0
                      ? Icons.code_rounded
                      : Icons.design_services_rounded,
                  color: Colors.white.withOpacity(.92),
                  size: 46,
                ),
              ),
              Positioned(
                top: 10,
                left: 10,
                child: _circleWhiteIcon(Icons.favorite_border_rounded),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.18),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'الأكثر طلبًا',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 8,
                left: 10,
                child: Text(
                  '\$${prices[index]}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 22,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    titles[index],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF171A2C),
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'محتوى تدريبي احترافي للمبتدئين والمحترفين',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: Colors.black.withOpacity(.48),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Color(0xFFFFB800),
                        size: 17,
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        '4.8',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 11.5,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        teachers[index],
                        style: TextStyle(
                          fontSize: 11.5,
                          color: Colors.black.withOpacity(.55),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _pillButton(label: 'أضف للمفضلة', dark: true),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _pillButton(label: 'احجز الآن', dark: false),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleWhiteIcon(IconData icon) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.90),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 16, color: const Color(0xFF6E6E73)),
    );
  }

  Widget _pillButton({required String label, required bool dark}) {
    return Container(
      height: 34,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF213CFF) : const Color(0xFF1DCF9D),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 11.5,
        ),
      ),
    );
  }
}

class _InstructorsSection extends StatelessWidget {
  const _InstructorsSection();

  @override
  Widget build(BuildContext context) {
    final items = [
      ('أحمد السيد', 'التصميم', const Color(0xFF5F63FF)),
      ('فاطمة محمود', 'التسويق', const Color(0xFF16C79A)),
      ('محمد عبدالله', 'البرمجة', const Color(0xFFFF7A2D)),
    ];

    return SizedBox(
      height: 110,
      child: ListView.separated(
        reverse: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) {
          final item = items[i];
          return _InstructorAvatar(
            name: item.$1,
            role: item.$2,
            color: item.$3,
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 18),
        itemCount: items.length,
      ),
    );
  }
}

class _InstructorAvatar extends StatelessWidget {
  final String name;
  final String role;
  final Color color;

  const _InstructorAvatar({
    required this.name,
    required this.role,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 92,
      child: Column(
        children: [
          Container(
            width: 76,
            height: 76,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: SweepGradient(
                colors: [
                  color,
                  color.withOpacity(.7),
                  const Color(0xFFFFA92A),
                  color,
                ],
              ),
            ),
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: CircleAvatar(
                backgroundColor: color.withOpacity(.18),
                child: Text(
                  name.characters.first,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w900,
                    fontSize: 28,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 12.5,
              color: Color(0xFF171A2C),
            ),
          ),
          Text(
            role,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 10.5,
              color: Colors.black.withOpacity(.46),
            ),
          ),
        ],
      ),
    );
  }
}

class _StudentsOpinionsSection extends StatelessWidget {
  const _StudentsOpinionsSection();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 168,
      child: ListView.separated(
        reverse: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) => const _OpinionCard(),
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: 2,
      ),
    );
  }
}

class _OpinionCard extends StatelessWidget {
  const _OpinionCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 285,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: const Color(0xFFEEF4FF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.chat_bubble_rounded,
              color: Color(0xFF5A56F2),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'حسين محمد',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                    color: Color(0xFF171A2C),
                  ),
                ),
                SizedBox(height: 3),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFB800),
                      size: 16,
                    ),
                    Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFB800),
                      size: 16,
                    ),
                    Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFB800),
                      size: 16,
                    ),
                    Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFB800),
                      size: 16,
                    ),
                    Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFB800),
                      size: 16,
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Expanded(
                  child: Text(
                    'منصة ممتازة جدًا وساعدتني أفهم المحتوى بشكل أفضل، والتنظيم داخل الكورسات مريح جدًا وسهل.',
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.45,
                      color: Color(0xFF666A7A),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyTasksCard extends StatelessWidget {
  const _DailyTasksCard();

  @override
  Widget build(BuildContext context) {
    final items = [
      ('حل الواجب - الفصل الثالث', true, true),
      ('جلسة لايف البرمجة اليومية', false, false),
      ('رفع مشروع الواجهة الأولى', false, true),
      ('مراجعة الدرس السابق', true, false),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _whiteCardDecoration(),
      child: Column(
        children: List.generate(items.length, (i) {
          final item = items[i];
          return Column(
            children: [
              _TaskRow(title: item.$1, done: item.$2, hasVideo: item.$3),
              if (i != items.length - 1)
                Divider(height: 18, color: Colors.black.withOpacity(.06)),
            ],
          );
        }),
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  final String title;
  final bool done;
  final bool hasVideo;

  const _TaskRow({
    required this.title,
    required this.done,
    required this.hasVideo,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          done ? Icons.check_circle_outline : Icons.radio_button_unchecked,
          color: done ? const Color(0xFF23C884) : const Color(0xFF99A0B5),
          size: 22,
        ),
        const SizedBox(width: 10),
        if (hasVideo)
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F2FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.videocam_outlined,
              size: 15,
              color: Color(0xFF635AF7),
            ),
          ),
        if (hasVideo) const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 13,
              color: Color(0xFF171A2C),
            ),
          ),
        ),
      ],
    );
  }
}

class _LatestActivitiesCard extends StatelessWidget {
  const _LatestActivitiesCard();

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        'تم رفع الواجب في البرمجة العملية',
        Icons.upload_file_rounded,
        const Color(0xFF9BA1B5),
      ),
      (
        'تم إنهاء اختبار البرمجة النهائية',
        Icons.check_box_rounded,
        const Color(0xFF25C87F),
      ),
      (
        'حصلت على وسام الإنجاز اليومي',
        Icons.workspace_premium_rounded,
        const Color(0xFFFFB33A),
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _whiteCardDecoration(),
      child: Column(
        children: items
            .map(
              (e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Icon(e.$2, color: e.$3, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        e.$1,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                          color: Color(0xFF171A2C),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _AchievementsGrid extends StatelessWidget {
  const _AchievementsGrid();

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        'نجم الامتياز',
        'حصلت على 50 نقطة',
        Icons.star_outline_rounded,
        const Color(0xFFFFC34D),
      ),
      (
        'بطل الاختبارات',
        'أنجزت 10 اختبارات',
        Icons.emoji_events_outlined,
        const Color(0xFFD49B22),
      ),
      (
        'مكتشف المشاريع',
        'أنهيت أول مشروع',
        Icons.diamond_outlined,
        const Color(0xFF29B7FF),
      ),
      (
        'محبّ التعليم الإلكتروني',
        'تقدّم ملحوظ',
        Icons.brush_outlined,
        const Color(0xFF24C79C),
      ),
    ];

    return GridView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.45,
      ),
      itemBuilder: (_, i) {
        final item = items[i];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: _whiteCardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Icon(item.$3, color: item.$4, size: 24),
              const Spacer(),
              Text(
                item.$1,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                  color: Color(0xFF171A2C),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.$2,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.black.withOpacity(.46),
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _QuickStatsSection extends StatelessWidget {
  const _QuickStatsSection();

  @override
  Widget build(BuildContext context) {
    final items = [
      ('89', 'عدد الدروس', Icons.receipt_long_rounded, const Color(0xFFFF8E71)),
      ('156', 'عدد الساعات', Icons.timelapse_rounded, const Color(0xFF25C884)),
      (
        '12',
        'الدورات المتاحة',
        Icons.menu_book_rounded,
        const Color(0xFF5F63FF),
      ),
    ];

    return Row(
      children: List.generate(items.length, (i) {
        final item = items[i];
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: i == items.length - 1 ? 0 : 10),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: _whiteCardDecoration(),
              child: Column(
                children: [
                  Icon(item.$3, color: item.$4, size: 18),
                  const SizedBox(height: 10),
                  Text(
                    item.$1,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 24,
                      color: Color(0xFF171A2C),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.$2,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black.withOpacity(.48),
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).reversed.toList(),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _whiteCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _FilterChipLike(label: 'آخر أسبوع', selected: true),
              _FilterChipLike(label: 'آخر شهر'),
              _FilterChipLike(label: 'آخر 3 شهور'),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 220,
            child: CustomPaint(
              painter: _ProgressChartPainter(),
              child: Container(),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipLike extends StatelessWidget {
  final String label;
  final bool selected;

  const _FilterChipLike({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFF0F3FF) : const Color(0xFFF8F8FA),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: selected
              ? const Color(0xFF5F63FF).withOpacity(.18)
              : const Color(0xFFE8E9EE),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? const Color(0xFF5F63FF) : const Color(0xFF70768A),
          fontWeight: FontWeight.w800,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _ProgressChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = const Color(0xFFE9EBF1)
      ..strokeWidth = 1;

    const leftPad = 28.0;
    const bottomPad = 26.0;
    final chartW = size.width - leftPad - 14;
    final chartH = size.height - bottomPad - 18;

    for (int i = 0; i < 4; i++) {
      final y = 12 + (chartH / 3) * i;
      canvas.drawLine(
        Offset(leftPad, y),
        Offset(leftPad + chartW, y),
        gridPaint,
      );
    }

    for (int i = 0; i < 4; i++) {
      final x = leftPad + (chartW / 3) * i;
      canvas.drawLine(Offset(x, 12), Offset(x, 12 + chartH), gridPaint);
    }

    final points = [
      Offset(leftPad + 0, 12 + chartH * .66),
      Offset(leftPad + chartW / 3, 12 + chartH * .56),
      Offset(leftPad + chartW * 2 / 3, 12 + chartH * .48),
      Offset(leftPad + chartW, 12 + chartH * .40),
    ];

    final linePaint = Paint()
      ..color = const Color(0xFF5D64FF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(path, linePaint);

    final dotPaint = Paint()..color = const Color(0xFF5D64FF);
    for (final p in points) {
      canvas.drawCircle(p, 4.5, dotPaint);
      canvas.drawCircle(
        p,
        9,
        Paint()..color = const Color(0xFF5D64FF).withOpacity(.10),
      );
    }

    final tp = TextPainter(textDirection: TextDirection.rtl);

    final yLabels = ['100', '75', '50', '25'];
    for (int i = 0; i < yLabels.length; i++) {
      tp.text = TextSpan(
        text: yLabels[i],
        style: const TextStyle(
          fontSize: 10,
          color: Color(0xFF9197AA),
          fontWeight: FontWeight.w700,
        ),
      );
      tp.layout();
      tp.paint(canvas, Offset(0, (12 + (chartH / 3) * i) - 6));
    }

    final xLabels = ['أسبوع 1', 'أسبوع 2', 'أسبوع 3', 'أسبوع 4'];
    for (int i = 0; i < xLabels.length; i++) {
      tp.text = TextSpan(
        text: xLabels[i],
        style: const TextStyle(
          fontSize: 10,
          color: Color(0xFF9197AA),
          fontWeight: FontWeight.w700,
        ),
      );
      tp.layout();
      final x = leftPad + (chartW / 3) * i - (tp.width / 2);
      tp.paint(canvas, Offset(x, size.height - 18));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

BoxDecoration _whiteCardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(22),
    boxShadow: const [
      BoxShadow(color: Color(0x12000000), blurRadius: 18, offset: Offset(0, 8)),
    ],
  );
}

double _clamp(double value, double min, double max) {
  return value.clamp(min, max).toDouble();
}
