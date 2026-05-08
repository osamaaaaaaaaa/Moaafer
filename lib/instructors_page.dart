import 'package:flutter/material.dart';

// ─── Instructors Page ─────────────────────────────────────────────────────────
class InstructorsPage extends StatelessWidget {
  const InstructorsPage({super.key});

  static final List<_InstructorData> _instructors = [
    _InstructorData(
      name: 'م. أحمد السعيد',
      specialty: 'هندسة البرمجيات',
      rating: 4.9,
      students: 1240,
      lessons: 38,
      avatarColor: const Color(0xFF3D7BFF),
      avatarLetter: 'أ',
      isFeatured: true,
    ),
    _InstructorData(
      name: 'د. خديجة بن زين',
      specialty: 'علم البيانات والذكاء الاصطناعي',
      rating: 4.7,
      students: 890,
      lessons: 24,
      avatarColor: const Color(0xFFE91E8C),
      avatarLetter: 'خ',
    ),
    _InstructorData(
      name: 'د. يوسف لخضر',
      specialty: 'تصميم واجهات المستخدم',
      rating: 4.8,
      students: 1050,
      lessons: 31,
      avatarColor: const Color(0xFF9C27B0),
      avatarLetter: 'ي',
      isFeatured: true,
    ),
    _InstructorData(
      name: 'أ. أحمد محمد إبراهيم',
      specialty: 'تطوير تطبيقات الجوال',
      rating: 4.6,
      students: 740,
      lessons: 19,
      avatarColor: const Color(0xFF00BCD4),
      avatarLetter: 'أ',
    ),
    _InstructorData(
      name: 'أ. أحمد عبدالرحمن',
      specialty: 'الأمن السيبراني',
      rating: 4.9,
      students: 1560,
      lessons: 44,
      avatarColor: const Color(0xFF4CAF50),
      avatarLetter: 'أ',
      isFeatured: true,
    ),
    _InstructorData(
      name: 'م. صلاح محمد حسين',
      specialty: 'قواعد البيانات',
      rating: 4.5,
      students: 620,
      lessons: 17,
      avatarColor: const Color(0xFFFF5722),
      avatarLetter: 'ص',
    ),
    _InstructorData(
      name: 'د. أبي صالحين',
      specialty: 'الشبكات والبنية التحتية',
      rating: 4.7,
      students: 830,
      lessons: 22,
      avatarColor: const Color(0xFF607D8B),
      avatarLetter: 'أ',
    ),
    _InstructorData(
      name: 'أ. ياسر محمد صالح',
      specialty: 'التسويق الرقمي',
      rating: 4.8,
      students: 990,
      lessons: 29,
      avatarColor: const Color(0xFFFF9800),
      avatarLetter: 'ي',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        appBar: _InstructorsAppBar(),
        body: _InstructorsBody(instructors: _instructors),
      ),
    );
  }
}

// ─── AppBar ───────────────────────────────────────────────────────────────────
class _InstructorsAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => const Size.fromHeight(62);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF8F8F9),
      elevation: 0,
      centerTitle: true,
      automaticallyImplyLeading: false,
      title: const Text(
        'المدرسين والمحاضرين',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w900,
          color: Color(0xFF1A1D2E),
        ),
      ),
      leading: Padding(
        padding: const EdgeInsets.only(right: 12),
        child: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color(0xFF1A1D2E),
            size: 20,
          ),
          onPressed: () => Navigator.maybePop(context),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: IconButton(
            icon: const Icon(
              Icons.search_rounded,
              color: Color(0xFF1A1D2E),
              size: 24,
            ),
            onPressed: () {},
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: const Color(0xFFEEEEF2), height: 1),
      ),
    );
  }
}

// ─── Body ─────────────────────────────────────────────────────────────────────
class _InstructorsBody extends StatelessWidget {
  final List<_InstructorData> instructors;
  const _InstructorsBody({required this.instructors});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      itemCount: instructors.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) =>
          _InstructorCard(data: instructors[index]),
    );
  }
}

// ─── Instructor Card ──────────────────────────────────────────────────────────
class _InstructorCard extends StatelessWidget {
  final _InstructorData data;
  const _InstructorCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // ── Photo header ──────────────────────────────────────────────────
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Stack(
              children: [
                // Gradient background as photo placeholder
                Container(
                  width: double.infinity,
                  height: 180,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        data.avatarColor.withOpacity(0.85),
                        data.avatarColor.withOpacity(0.55),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.25),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.6),
                              width: 3,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            data.avatarLetter,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          data.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          data.specialty,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.85),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Featured badge
                if (data.isFeatured)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFB300),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star_rounded,
                              color: Colors.white, size: 12),
                          SizedBox(width: 3),
                          Text(
                            'مميز',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          // ── Info row ──────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              textDirection: TextDirection.rtl,
              children: [
                // Rating
                _StatChip(
                  icon: Icons.star_rounded,
                  iconColor: const Color(0xFFFFB300),
                  value: data.rating.toStringAsFixed(1),
                  label: 'تقييم',
                ),
                const SizedBox(width: 8),
                // Students
                _StatChip(
                  icon: Icons.people_rounded,
                  iconColor: const Color(0xFF3D7BFF),
                  value: _formatNum(data.students),
                  label: 'طالب',
                ),
                const SizedBox(width: 8),
                // Lessons
                _StatChip(
                  icon: Icons.play_lesson_rounded,
                  iconColor: const Color(0xFF4CAF50),
                  value: data.lessons.toString(),
                  label: 'درس',
                ),
                const Spacer(),
                // Subscribe button
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: data.avatarColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    minimumSize: const Size(80, 38),
                  ),
                  child: const Text(
                    'متابعة',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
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

  String _formatNum(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}k';
    return n.toString();
  }
}

// ─── Stat Chip ────────────────────────────────────────────────────────────────
class _StatChip extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  const _StatChip({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor, size: 14),
            const SizedBox(width: 3),
            Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w900,
                color: Color(0xFF1A1D2E),
              ),
            ),
          ],
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: Color(0xFF9898A6),
          ),
        ),
      ],
    );
  }
}

// ─── Data Model ───────────────────────────────────────────────────────────────
class _InstructorData {
  final String name;
  final String specialty;
  final double rating;
  final int students;
  final int lessons;
  final Color avatarColor;
  final String avatarLetter;
  final bool isFeatured;

  const _InstructorData({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.students,
    required this.lessons,
    required this.avatarColor,
    required this.avatarLetter,
    this.isFeatured = false,
  });
}
