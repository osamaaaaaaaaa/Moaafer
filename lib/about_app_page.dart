import 'package:flutter/material.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_forward_ios_rounded,
                color: Color(0xFF1A1D2E), size: 20),
            onPressed: () => Navigator.maybePop(context),
          ),
          title: const Text('عن التطبيق',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1A1D2E))),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(color: const Color(0xFFEEEEF2), height: 1),
          ),
        ),
        body: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
          children: const [
            _AppHeaderCard(),
            SizedBox(height: 20),
            _StatsSection(),
            SizedBox(height: 20),
            _InfoSection(
              icon: Icons.visibility_rounded,
              color: Color(0xFF5552F2),
              title: 'رؤيتنا',
              content:
                  'نسعى إلى أن نكون المنصة التعليمية الأولى في العالم العربي، التي توفر تعليماً عالي الجودة يتاح للجميع بأسعار مناسبة وبأسلوب تفاعلي مبتكر.',
            ),
            SizedBox(height: 12),
            _InfoSection(
              icon: Icons.flag_rounded,
              color: Color(0xFF4CAF50),
              title: 'رسالتنا',
              content:
                  'تمكين الطلاب والمتعلمين من تحقيق أهدافهم الأكاديمية والمهنية من خلال توفير محتوى تعليمي متميز ومدرسين خبراء في مجالاتهم.',
            ),
            SizedBox(height: 20),
            _FeaturesSection(),
            SizedBox(height: 20),
            _ValuesSection(),
            SizedBox(height: 20),
            _AchievementsSection(),
            SizedBox(height: 20),
            _VersionCard(),
          ],
        ),
      ),
    );
  }
}

// ─── App Header ───────────────────────────────────────────────────────────────
class _AppHeaderCard extends StatelessWidget {
  const _AppHeaderCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF5552F2), Color(0xFF4A5AFA), Color(0xFF22C7A4)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
              color: Color(0x255552F2), blurRadius: 24, offset: Offset(0, 10))
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Icon(Icons.school_rounded,
                color: Colors.white, size: 44),
          ),
          const SizedBox(height: 16),
          const Text('منصة معافر التعليمية',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Colors.white)),
          const SizedBox(height: 8),
          Text(
            'تعلّم اليوم، قُد غداً. منصتك الأولى للتعليم المتميز',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 13,
                color: Colors.white.withOpacity(0.85),
                height: 1.5),
          ),
        ],
      ),
    );
  }
}

// ─── Stats ────────────────────────────────────────────────────────────────────
class _StatsSection extends StatelessWidget {
  const _StatsSection();

  static const _stats = [
    ('+500', 'دورة'),
    ('+10,000', 'طالب'),
    ('95%', 'رضا'),
    ('+50', 'محاضر'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
              color: Color(0x0D000000), blurRadius: 12, offset: Offset(0, 4))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: _stats.map((s) => _StatItem(value: s.$1, label: s.$2)).toList(),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value, label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: Color(0xFF5552F2))),
        const SizedBox(height: 4),
        Text(label,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF9898A6))),
      ],
    );
  }
}

// ─── Info Section ─────────────────────────────────────────────────────────────
class _InfoSection extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title, content;

  const _InfoSection({
    required this.icon,
    required this.color,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
              color: Color(0x0A000000), blurRadius: 10, offset: Offset(0, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            textDirection: TextDirection.rtl,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(width: 10),
              Text(title,
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1A1D2E))),
            ],
          ),
          const SizedBox(height: 12),
          Text(content,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF6B6B7E),
                  fontWeight: FontWeight.w500,
                  height: 1.7)),
        ],
      ),
    );
  }
}

// ─── Features ─────────────────────────────────────────────────────────────────
class _FeaturesSection extends StatelessWidget {
  const _FeaturesSection();

  static const _features = [
    (Icons.verified_rounded, Color(0xFF5552F2), 'محتوى تعليمي متميز',
        'دورات مصممة بعناية من قِبل خبراء معتمدين'),
    (Icons.timer_rounded, Color(0xFFFF9800), 'تعلّم في أي وقت',
        'محتوى متاح على مدار الساعة في أي مكان'),
    (Icons.workspace_premium_rounded, Color(0xFF4CAF50), 'شهادات معتمدة',
        'احصل على شهادات موثقة ومعترف بها'),
    (Icons.groups_rounded, Color(0xFF00BCD4), 'مجتمع تعليمي',
        'تواصل مع آلاف الطلاب وتبادل المعرفة'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
              color: Color(0x0D000000), blurRadius: 12, offset: Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('مميزاتنا',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1A1D2E))),
          const SizedBox(height: 14),
          ..._features.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: f.$2.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Icon(f.$1, color: f.$2, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        textDirection: TextDirection.rtl,
                        children: [
                          Text(f.$3,
                              textDirection: TextDirection.rtl,
                              style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF1A1D2E))),
                          const SizedBox(height: 2),
                          Text(f.$4,
                              textDirection: TextDirection.rtl,
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF9898A6),
                                  fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

// ─── Values ───────────────────────────────────────────────────────────────────
class _ValuesSection extends StatelessWidget {
  const _ValuesSection();

  static const _values = [
    (Icons.star_rounded, Color(0xFFFFB300), 'الجودة'),
    (Icons.favorite_rounded, Color(0xFFE91E63), 'التفاني'),
    (Icons.lightbulb_rounded, Color(0xFF5552F2), 'الابتكار'),
    (Icons.handshake_rounded, Color(0xFF4CAF50), 'الشراكة'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
              color: Color(0x0D000000), blurRadius: 12, offset: Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('قيمنا',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1A1D2E))),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _values.map((v) => _ValueItem(v)).toList(),
          ),
        ],
      ),
    );
  }
}

class _ValueItem extends StatelessWidget {
  final (IconData, Color, String) data;
  const _ValueItem(this.data);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: data.$2.withOpacity(0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(data.$1, color: data.$2, size: 28),
        ),
        const SizedBox(height: 6),
        Text(data.$3,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1D2E))),
      ],
    );
  }
}

// ─── Achievements ─────────────────────────────────────────────────────────────
class _AchievementsSection extends StatelessWidget {
  const _AchievementsSection();

  static const _items = [
    'أول منصة تعليمية عربية بنظام الذكاء الاصطناعي',
    'شراكات مع أكثر من 20 جامعة معتمدة',
    'جائزة أفضل تطبيق تعليمي 2023',
    'تصنيف 4.8 نجوم على متاجر التطبيقات',
    'خدمة أكثر من 10,000 طالب حول العالم',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
              color: Color(0x0D000000), blurRadius: 12, offset: Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('إنجازاتنا',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1A1D2E))),
          const SizedBox(height: 14),
          ..._items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  textDirection: TextDirection.rtl,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: const BoxDecoration(
                        color: Color(0xFFEEEDFF),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check_rounded,
                          color: Color(0xFF5552F2), size: 14),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(item,
                          textDirection: TextDirection.rtl,
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF3A3A50),
                              height: 1.4)),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

// ─── Version Card ─────────────────────────────────────────────────────────────
class _VersionCard extends StatelessWidget {
  const _VersionCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: const [
          Text('منصة معافر التعليمية',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF5552F2))),
          SizedBox(height: 4),
          Text('الإصدار 1.0.0',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF9898A6),
                  fontWeight: FontWeight.w600)),
          SizedBox(height: 4),
          Text('© 2024 جميع الحقوق محفوظة',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFFB0B0BE),
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
