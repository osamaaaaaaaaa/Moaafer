import 'package:flutter/material.dart';

class CourseDetailsPage extends StatefulWidget {
  const CourseDetailsPage({super.key});

  @override
  State<CourseDetailsPage> createState() => _CourseDetailsPageState();
}

class _CourseDetailsPageState extends State<CourseDetailsPage> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final sidePadding = _clamp(width * 0.04, 14, 18);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F4),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: EdgeInsets.fromLTRB(sidePadding, 10, sidePadding, 130),
              children: [
                const _CourseDetailsTopBar(),
                const SizedBox(height: 18),
                const _CourseHeroCard(),
                const SizedBox(height: 18),
                Row(
                  textDirection: TextDirection.rtl,
                  children: const [
                    Text(
                      'محتوى الكورس',
                      style: TextStyle(
                        color: Color(0xFF171A2C),
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text('📚', style: TextStyle(fontSize: 18)),
                  ],
                ),
                const SizedBox(height: 10),
                _CourseTabsCard(
                  selectedTab: selectedTab,
                  onTabChanged: (index) {
                    setState(() => selectedTab = index);
                  },
                ),
              ],
            ),
            Positioned(left: 16, bottom: 82, child: _WhatsappBubble()),
          ],
        ),
      ),
      bottomNavigationBar: const _SimpleBottomNav(),
    );
  }
}

class _CourseDetailsTopBar extends StatelessWidget {
  const _CourseDetailsTopBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: const BoxDecoration(
        color: Color(0xFFF8F8F9),
        border: Border(bottom: BorderSide(color: Color(0x11000000))),
      ),
      child: Row(
        textDirection: TextDirection.ltr,
        children: [
          const SizedBox(width: 6),
          _topCircleIcon(Icons.menu_rounded),
          const SizedBox(width: 8),
          _topCircleIcon(Icons.dark_mode_outlined),
          const SizedBox(width: 8),
          Stack(
            clipBehavior: Clip.none,
            children: [
              _topCircleIcon(Icons.notifications_none_rounded),
              Positioned(
                right: -2,
                top: -3,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF7A2D),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Center(
                    child: Text(
                      '2',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 9,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF4E5BF4), Color(0xFF22C7A4)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Center(
              child: Text(
                'i',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 22,
                ),
              ),
            ),
          ),
          const Spacer(),
          const Text(
            'اصيل الكورس',
            style: TextStyle(
              color: Color(0xFF171A2C),
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F1FF),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.videocam_outlined,
              color: Color(0xFF5B56F6),
              size: 20,
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
    );
  }

  Widget _topCircleIcon(IconData icon) {
    return Container(
      width: 42,
      height: 42,
      decoration: const BoxDecoration(
        color: Color(0xFFF1F1F4),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Color(0xFF171A2C), size: 22),
    );
  }
}

class _CourseHeroCard extends StatelessWidget {
  const _CourseHeroCard();

  @override
  Widget build(BuildContext context) {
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
          SizedBox(
            height: 255,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  child: Image.network(
                    'https://images.unsplash.com/photo-1635070041078-e363dbe005cb?q=80&w=1200&auto=format&fit=crop',
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) {
                      return Container(
                        color: const Color(0xFFE5E5E5),
                        child: const Center(
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            size: 40,
                            color: Colors.black54,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.65),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.share_outlined,
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
                Center(
                  child: Container(
                    width: 78,
                    height: 78,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      size: 42,
                      color: Color(0xFF584AF6),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xDD1F1F23),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text(
                          '450',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(width: 6),
                        Text(
                          'جنيه',
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text(
                  'أساسيات الجبر - المعادلات والمتغيرات',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: Color(0xFF2564FF),
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Color(0xFF8A47FF), Color(0xFF386EFF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: const Icon(
                        Icons.emoji_events_rounded,
                        color: Color(0xFFFFC94D),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'أحمد محمد',
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: Color(0xFF171A2C),
                              fontWeight: FontWeight.w900,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'الرياضيات',
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: Color(0xFF959CB1),
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    _InfoPill(
                      icon: Icons.star_rounded,
                      color: Color(0xFFFFB800),
                      text: '4.9',
                    ),
                    _InfoPill(
                      icon: Icons.access_time_rounded,
                      color: Color(0xFF4B70FF),
                      text: '3 ساعات',
                    ),
                    _InfoPill(
                      icon: Icons.play_circle_fill_rounded,
                      color: Color(0xFFFF4667),
                      text: '9 درس',
                    ),
                    _InfoPill(
                      icon: Icons.groups_rounded,
                      color: Color(0xFFA15DFF),
                      text: '850',
                    ),
                    _InfoPill(
                      icon: Icons.trending_up_rounded,
                      color: Color(0xFF09B787),
                      text: 'متوسط',
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  height: 54,
                  decoration: BoxDecoration(
                    color: const Color(0xFF08B692),
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x2508B692),
                        blurRadius: 16,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      textDirection: TextDirection.rtl,
                      children: [
                        Icon(
                          Icons.workspace_premium_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'اشترك الآن',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                          ),
                        ),
                      ],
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

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;

  const _InfoPill({
    required this.icon,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F7),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        textDirection: TextDirection.rtl,
        children: [
          Icon(icon, size: 17, color: color),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(
              color: Color(0xFF171A2C),
              fontWeight: FontWeight.w900,
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _CourseTabsCard extends StatelessWidget {
  final int selectedTab;
  final ValueChanged<int> onTabChanged;

  const _CourseTabsCard({
    required this.selectedTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFB),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              textDirection: TextDirection.rtl,
              children: [
                Expanded(
                  child: _TabButton(
                    title: 'محتوى المحاضرة',
                    icon: Icons.menu_book_outlined,
                    active: selectedTab == 0,
                    onTap: () => onTabChanged(0),
                  ),
                ),
                Expanded(
                  child: _TabButton(
                    title: 'الوصف',
                    icon: Icons.description_outlined,
                    active: selectedTab == 1,
                    onTap: () => onTabChanged(1),
                  ),
                ),
                Expanded(
                  child: _TabButton(
                    title: 'أسئلتي',
                    icon: Icons.chat_bubble_outline_rounded,
                    active: selectedTab == 2,
                    onTap: () => onTabChanged(2),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Divider(color: Colors.black.withOpacity(.08), height: 1),
            const SizedBox(height: 14),
            if (selectedTab == 0) const _LecturesTabContent(),
            if (selectedTab == 1) const _DescriptionTabContent(),
            if (selectedTab == 2) const _QuestionsTabContent(),
          ],
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const _TabButton({
    required this.title,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          border: active
              ? const Border(
                  bottom: BorderSide(color: Color(0xFF2564FF), width: 3),
                )
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          textDirection: TextDirection.rtl,
          children: [
            Icon(
              icon,
              color: active ? const Color(0xFF2564FF) : const Color(0xFF2A2E3F),
              size: 19,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: active
                      ? const Color(0xFF2564FF)
                      : const Color(0xFF2A2E3F),
                  fontWeight: FontWeight.w900,
                  fontSize: 13.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LecturesTabContent extends StatelessWidget {
  const _LecturesTabContent();

  @override
  Widget build(BuildContext context) {
    final items = [
      ('مقدمة في الجبر', '5 دروس'),
      ('المعادلات الخطية', '3 دروس'),
      ('المتغيرات والثوابت', '4 دروس'),
      ('حل المسائل التطبيقية', '2 درس'),
    ];

    return Column(
      children: List.generate(items.length, (index) {
        final item = items[index];
        return Padding(
          padding: EdgeInsets.only(bottom: index == items.length - 1 ? 0 : 12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F4F6),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE8E8EC)),
            ),
            child: Row(
              textDirection: TextDirection.rtl,
              children: [
                Expanded(
                  child: Text(
                    item.$1,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Color(0xFF171A2C),
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  item.$2,
                  style: const TextStyle(
                    color: Color(0xFF8B91A7),
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Color(0xFF8B91A7),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _DescriptionTabContent extends StatelessWidget {
  const _DescriptionTabContent();

  @override
  Widget build(BuildContext context) {
    final points = [
      'فهم المتغيرات والثوابت والعمليات الجبرية',
      'حل المعادلات الخطية من الدرجة الأولى',
      'التعامل مع المعادلات متعددة المتغيرات',
      'تطبيقات عملية على مسائل الحياة اليومية',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const Text(
          'تعلّم أساسيات الجبر من البداية مع التركيز على المعادلات الخطية والمتغيرات والعمليات الجبرية. كورس شامل يؤهلك لفهم مفاهيم الرياضيات المتقدمة.',
          textAlign: TextAlign.right,
          style: TextStyle(
            color: Color(0xFF2A2E3F),
            fontWeight: FontWeight.w700,
            fontSize: 14,
            height: 1.8,
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'ما ستتعلمه من هذا الكورس:',
          textAlign: TextAlign.right,
          style: TextStyle(
            color: Color(0xFF171A2C),
            fontWeight: FontWeight.w900,
            fontSize: 17,
          ),
        ),
        const SizedBox(height: 12),
        ...points.map(
          (point) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              textDirection: TextDirection.rtl,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Icon(Icons.circle, size: 8, color: Color(0xFF2564FF)),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    point,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Color(0xFF2A2E3F),
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      height: 1.7,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _QuestionsTabContent extends StatelessWidget {
  const _QuestionsTabContent();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline_rounded,
            size: 44,
            color: Colors.black.withOpacity(.20),
          ),
          const SizedBox(height: 12),
          const Text(
            'لا توجد أسئلة حتى الآن',
            style: TextStyle(
              color: Color(0xFF171A2C),
              fontWeight: FontWeight.w900,
              fontSize: 22,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'كن أول من يسأل سؤالًا في هذا الكورس',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.black.withOpacity(.45),
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2E7DFF), Color(0xFF5B3FF5)],
                begin: Alignment.centerRight,
                end: Alignment.centerLeft,
              ),
              borderRadius: BorderRadius.circular(999),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x1A4D5DF2),
                  blurRadius: 14,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: const Text(
              'اطرح سؤال',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WhatsappBubble extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFF18C65A),
            boxShadow: [
              BoxShadow(
                color: Color(0x25000000),
                blurRadius: 14,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Icon(Icons.whatshot, color: Colors.white, size: 30),
        ),
        Positioned(
          right: 1,
          top: -2,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: const Color(0xFFFF3647),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

class _SimpleBottomNav extends StatelessWidget {
  const _SimpleBottomNav();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 78,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1798F7), Color(0xFF1FD0A6)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        textDirection: TextDirection.ltr,
        children: const [
          _NavItem(icon: Icons.home_outlined, label: 'الرئيسية'),
          _NavItem(icon: Icons.videocam_outlined, label: 'المحاضرات'),
          _NavItem(icon: Icons.credit_card_rounded, label: 'اشتراكاتي'),
          _NavItem(icon: Icons.more_horiz_rounded, label: 'المزيد'),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 23),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

double _clamp(double value, double min, double max) {
  return value.clamp(min, max).toDouble();
}
