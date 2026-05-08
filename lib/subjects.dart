import 'package:flutter/material.dart';

class SecondarySubjectsPage extends StatelessWidget {
  const SecondarySubjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final padding = _clamp(width * 0.04, 14, 20);

    final subjects = <SubjectItem>[
      SubjectItem(
        title: 'الفيزياء',
        lectures: 10,
        icon: Icons.bolt_rounded,
        bgColor: const Color(0xFFDFF0EA),
        accentColor: const Color(0xFF13B48B),
        decorColor: const Color(0xFFCFE2DB),
      ),
      SubjectItem(
        title: 'الرياضيات',
        lectures: 12,
        icon: Icons.calculate_outlined,
        bgColor: const Color(0xFFE7ECF6),
        accentColor: const Color(0xFF5956F7),
        decorColor: const Color(0xFFD5DCE8),
      ),
      SubjectItem(
        title: 'الاحياء',
        lectures: 12,
        icon: Icons.biotech_outlined,
        bgColor: const Color(0xFFF0EAF6),
        accentColor: const Color(0xFF9158F8),
        decorColor: const Color(0xFFDED5E8),
      ),
      SubjectItem(
        title: 'الكيمياء',
        lectures: 11,
        icon: Icons.science_outlined,
        bgColor: const Color(0xFFF4ECE2),
        accentColor: const Color(0xFFFF6A2B),
        decorColor: const Color(0xFFE1D9D0),
      ),
      SubjectItem(
        title: 'اللغة الإنجليزية',
        lectures: 13,
        icon: Icons.translate_rounded,
        bgColor: const Color(0xFFF4EFD9),
        accentColor: const Color(0xFFF0A10B),
        decorColor: const Color(0xFFE2DDC9),
      ),
      SubjectItem(
        title: 'اللغة العربية',
        lectures: 14,
        icon: Icons.menu_book_outlined,
        bgColor: const Color(0xFFF5E8F0),
        accentColor: const Color(0xFFE44E9F),
        decorColor: const Color(0xFFE2D6DE),
      ),
      SubjectItem(
        title: 'الجغرافيا',
        lectures: 9,
        icon: Icons.code_rounded,
        bgColor: const Color(0xFFE1F1EF),
        accentColor: const Color(0xFF1ABFB0),
        decorColor: const Color(0xFFD1E1DF),
      ),
      SubjectItem(
        title: 'التاريخ',
        lectures: 10,
        icon: Icons.segment_rounded,
        bgColor: const Color(0xFFF5E7EB),
        accentColor: const Color(0xFFEF4754),
        decorColor: const Color(0xFFE2D6DA),
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F4),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(padding, 18, padding, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const _TopStageTabs(),
              const SizedBox(height: 24),
              const _SectionHeader(),
              const SizedBox(height: 22),
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: subjects.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 18,
                    childAspectRatio: width < 390 ? 0.66 : 0.6,
                  ),
                  itemBuilder: (context, index) {
                    return SubjectCard(item: subjects[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopStageTabs extends StatelessWidget {
  const _TopStageTabs();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: _StageTab(
            title: 'الصف الأول الثانوي',
            active: true,
            icon: Icons.menu_book_outlined,
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _StageTab(
            title: 'الصف الثاني الثانوي',
            active: false,
            icon: null,
          ),
        ),
      ],
    );
  }
}

class _StageTab extends StatelessWidget {
  final String title;
  final bool active;
  final IconData? icon;

  const _StageTab({
    required this.title,
    required this.active,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        gradient: active
            ? const LinearGradient(
                colors: [Color(0xFF2D8CFF), Color(0xFF5B3FF5)],
                begin: Alignment.centerRight,
                end: Alignment.centerLeft,
              )
            : null,
        color: active ? null : Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: active
            ? const [
                BoxShadow(
                  color: Color(0x1A4D5DF2),
                  blurRadius: 16,
                  offset: Offset(0, 8),
                ),
              ]
            : const [
                BoxShadow(
                  color: Color(0x10000000),
                  blurRadius: 12,
                  offset: Offset(0, 6),
                ),
              ],
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: active ? Colors.white : const Color(0xFF171A2C),
                  fontSize: 14.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'مناهج الصف الأول الثانوي',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF171A2C),
                  height: 1.2,
                ),
              ),
              SizedBox(height: 4),
              Text(
                '8 مناهج متاحة',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF8B91A7),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),

        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: const Color(0xFFEDEAFF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.menu_book_outlined,
            color: Color(0xFF5B56F6),
            size: 20,
          ),
        ),
      ],
    );
  }
}

class SubjectCard extends StatelessWidget {
  final SubjectItem item;

  const SubjectCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final iconCircle = _clamp(width * 0.22, 96, 112);
    final titleSize = _clamp(width * 0.052, 15, 18);
    final buttonSize = _clamp(width * 0.12, 48, 56);

    return Container(
      decoration: BoxDecoration(
        color: item.bgColor,
        borderRadius: BorderRadius.circular(24),
        // boxShadow: const [
        //   BoxShadow(
        //     color: Color(0x14000000),
        //     blurRadius: 18,
        //     offset: Offset(0, 10),
        //   ),
        // ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -16,
            right: -16,
            child: Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: item.decorColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -16,
            left: -16,
            child: Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: item.decorColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(14, 16, 14, 16),
            child: Container(
              // color: Colors.amber,
              width: MediaQuery.sizeOf(context).width / 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: iconCircle,
                    height: iconCircle,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x16000000),
                          blurRadius: 16,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Icon(
                      item.icon,
                      color: item.accentColor,
                      size: iconCircle * 0.38,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    item.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: titleSize,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF171A2C),
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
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
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${item.lectures}',
                          style: TextStyle(
                            color: item.accentColor,
                            fontWeight: FontWeight.w900,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          'محاضرة',
                          style: TextStyle(
                            color: Color(0xFF7E8498),
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: buttonSize,
                    height: buttonSize,
                    decoration: BoxDecoration(
                      color: item.accentColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: item.accentColor.withOpacity(.35),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.chevron_left_rounded,
                      color: Colors.white,
                      size: 28,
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
}

class SubjectItem {
  final String title;
  final int lectures;
  final IconData icon;
  final Color bgColor;
  final Color accentColor;
  final Color decorColor;

  SubjectItem({
    required this.title,
    required this.lectures,
    required this.icon,
    required this.bgColor,
    required this.accentColor,
    required this.decorColor,
  });
}

double _clamp(double value, double min, double max) {
  return value.clamp(min, max).toDouble();
}
