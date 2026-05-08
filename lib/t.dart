import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:moaafer/CourseDetails.dart';
import 'package:moaafer/MathCoursesPage .dart';
import 'package:moaafer/n.dart';
import 'package:moaafer/subjects.dart';
import 'package:moaafer/more_page.dart';

class DemoScreen extends StatefulWidget {
  const DemoScreen({super.key});

  @override
  State<DemoScreen> createState() => _DemoScreenState();
}

class _DemoScreenState extends State<DemoScreen> {
  int currentIndex = 0;

  final List<Widget> _pages = const [
    M3aferHomeBody(),
    M3aferHomeBody(), // placeholder المحاضرات
    M3aferHomeBody(), // placeholder اشتراكاتي
    MorePage(),
  ];

  @override
  Widget build(BuildContext context) {
    // إذا كانت صفحة المزيد، نعرضها كاملة بدون AppBar خارجي
    if (currentIndex == 3) {
      return Scaffold(
        extendBody: true,
        body: const MorePage(),
        bottomNavigationBar: M3aferBottomNavBar(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() => currentIndex = index);
          },
        ),
      );
    }
    return Scaffold(
      extendBody: true,
      appBar: const M3aferAppBar(),
      body: CourseDetailsPage(),
      bottomNavigationBar: M3aferBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() => currentIndex = index);
        },
      ),
    );
  }
}

class M3aferAppBar extends StatelessWidget implements PreferredSizeWidget {
  const M3aferAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(82);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double iconCircle = _clamp(width * 0.125, 46, 56);
    final double iconSize = _clamp(width * 0.06, 24, 30);
    final double profileSize = _clamp(width * 0.13, 48, 58);
    final double logoFont = _clamp(width * 0.07, 26, 34);

    return Material(
      color: const Color(0xFFF8F8F9),
      elevation: 0,
      child: SafeArea(
        bottom: false,
        child: Container(
          height: preferredSize.height,
          padding: EdgeInsets.symmetric(
            horizontal: _clamp(width * 0.04, 14, 22),
            vertical: 10,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFFF8F8F9),
            boxShadow: [
              BoxShadow(
                color: Color(0x14000000),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            textDirection: TextDirection.ltr,
            children: [
              Row(
                children: [
                  _circleIconButton(
                    size: iconCircle,
                    iconSize: iconSize,
                    icon: Icons.menu_rounded,
                    iconColor: const Color(0xFF171A2C),
                    backgroundColor: const Color(0xFFF1F1F4),
                  ),
                  SizedBox(width: _clamp(width * 0.025, 8, 12)),
                  _circleIconButton(
                    size: iconCircle,
                    iconSize: iconSize - 1,
                    icon: Icons.dark_mode_outlined,
                    iconColor: const Color(0xFF171A2C),
                    backgroundColor: const Color(0xFFF1F1F4),
                  ),
                  SizedBox(width: _clamp(width * 0.025, 8, 12)),
                  _notificationButton(
                    size: iconCircle,
                    iconSize: iconSize - 1,
                    count: '2',
                  ),
                  SizedBox(width: _clamp(width * 0.025, 8, 12)),
                  _profileCircle(size: profileSize),
                ],
              ),
              const Spacer(),
              Row(
                textDirection: TextDirection.ltr,
                children: [
                  Icon(
                    Icons.school_rounded,
                    color: const Color(0xFF20222E),
                    size: _clamp(width * 0.08, 26, 34),
                  ),
                  SizedBox(width: _clamp(width * 0.015, 6, 8)),
                  Text(
                    'معافر',
                    style: TextStyle(
                      fontSize: logoFont,
                      fontWeight: FontWeight.w900,
                      height: 1,
                      color: const Color(0xFF5552F2),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _circleIconButton({
    required double size,
    required double iconSize,
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      child: Icon(icon, color: iconColor, size: iconSize),
    );
  }

  Widget _notificationButton({
    required double size,
    required double iconSize,
    required String count,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            color: Color(0xFFF1F1F4),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.notifications_none_rounded,
            color: const Color(0xFF171A2C),
            size: iconSize,
          ),
        ),
        Positioned(
          right: -2,
          top: -2,
          child: Container(
            width: size * 0.42,
            height: size * 0.42,
            decoration: BoxDecoration(
              color: const Color(0xFFFF7A2D),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            alignment: Alignment.center,
            child: Text(
              count,
              style: TextStyle(
                color: Colors.white,
                fontSize: size * 0.16,
                fontWeight: FontWeight.w800,
                height: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _profileCircle({required double size}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFF4E5BF4), Color(0xFF22C7A4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 16,
            offset: Offset(0, 7),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        'i',
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.48,
          fontWeight: FontWeight.w500,
          height: 1,
        ),
      ),
    );
  }
}

class M3aferBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const M3aferBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double barHeight = _clamp(width * 0.19, 76, 90);
    final double selectedBubble = _clamp(width * 0.20, 62, 76);
    final double iconSize = _clamp(width * 0.07, 22, 28);
    final double labelSize = _clamp(width * 0.034, 12, 14);

    final items = <_NavItemData>[
      const _NavItemData(label: 'الرئيسية', icon: Icons.home_outlined),
      const _NavItemData(
        label: 'المحادثات',
        icon: Icons.chat_bubble_outline_rounded,
      ),
      const _NavItemData(label: 'اشتراكاتي', icon: Icons.subscriptions_outlined),
      const _NavItemData(label: 'المزيد', icon: Icons.more_horiz_rounded),
    ];

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          _clamp(width * 0.04, 10, 16),
          0,
          _clamp(width * 0.04, 10, 16),
          10,
        ),
        child: SizedBox(
          height: barHeight + (selectedBubble * 0.28),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                height: barHeight,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1699F7), Color(0xFF1FD0A6)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(0),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      blurRadius: 18,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  textDirection: TextDirection.ltr,
                  children: List.generate(items.length, (visualIndex) {
                    final int dataIndex = items.length - 1 - visualIndex;
                    final item = items[dataIndex];
                    final bool selected = currentIndex == dataIndex;

                    return Expanded(
                      child: GestureDetector(
                        onTap: () => onTap(dataIndex),
                        behavior: HitTestBehavior.opaque,
                        child: SizedBox(
                          height: barHeight,
                          child: selected
                              ? _selectedNavItem(
                                  item: item,
                                  bubbleSize: selectedBubble,
                                  iconSize: iconSize + 1,
                                  labelSize: labelSize,
                                )
                              : _normalNavItem(
                                  item: item,
                                  iconSize: iconSize,
                                  labelSize: labelSize,
                                ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _selectedNavItem({
    required _NavItemData item,
    required double bubbleSize,
    required double iconSize,
    required double labelSize,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Positioned(
          top: -bubbleSize * 0.34,
          child: Container(
            width: bubbleSize,
            height: bubbleSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFF8FEFF),
              border: Border.all(
                color: const Color(0xFF8DEBFF),
                width: math.max(3, bubbleSize * 0.05),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x16000000),
                  blurRadius: 14,
                  offset: Offset(0, 7),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Icon(
              item.icon,
              size: iconSize + 2,
              color: const Color(0xFF2AC8F2),
            ),
          ),
        ),
        Positioned(
          bottom: 8,
          child: Text(
            item.label,
            style: TextStyle(
              color: Colors.white,
              fontSize: labelSize + 0.5,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }

  Widget _normalNavItem({
    required _NavItemData item,
    required double iconSize,
    required double labelSize,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(item.icon, size: iconSize, color: Colors.white.withOpacity(0.90)),
        const SizedBox(height: 7),
        Text(
          item.label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.88),
            fontSize: labelSize,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _NavItemData {
  final String label;
  final IconData icon;

  const _NavItemData({required this.label, required this.icon});
}

double _clamp(double value, double min, double max) {
  return value.clamp(min, max).toDouble();
}
