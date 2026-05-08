import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:moaafer/profile_page.dart';
import 'package:moaafer/instructors_page.dart';
import 'package:moaafer/help_center_page.dart';
import 'package:moaafer/contact_us_page.dart';
import 'package:moaafer/about_app_page.dart';

// ─── Helper ───────────────────────────────────────────────────────────────────
double _clamp(double v, double mn, double mx) => v.clamp(mn, mx).toDouble();

// ─── More Page (صفحة المزيد) ──────────────────────────────────────────────────
class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        // ── AppBar ──────────────────────────────────────────────────────────
        appBar: _MoreAppBar(),
        // ── Body ────────────────────────────────────────────────────────────
        body: _MoreBody(),
        // ── Bottom Nav ──────────────────────────────────────────────────────
        bottomNavigationBar: _MoreBottomNavBar(),
        extendBody: true,
      ),
    );
  }
}

// ─── AppBar ───────────────────────────────────────────────────────────────────
class _MoreAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => const Size.fromHeight(62);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          textDirection: TextDirection.rtl,
          children: [
            // عنوان
            const Text(
              'المزيد',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: Color(0xFF1A1D2E),
              ),
            ),
            const Spacer(),
            // أيقونة القائمة
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F1F4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.menu_rounded,
                color: Color(0xFF1A1D2E),
                size: 22,
              ),
            ),
          ],
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: const Color(0xFFEEEEF2), height: 1),
      ),
    );
  }
}

// ─── Body ─────────────────────────────────────────────────────────────────────
class _MoreBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      physics: const BouncingScrollPhysics(),
      children: [
        // ── الحساب ──────────────────────────────────────────────────────────
        _SectionHeader(title: 'الحساب'),
        const SizedBox(height: 8),
        _SettingsCard(items: [
          _MoreItem(
            icon: Icons.person_rounded,
            iconBg: const Color(0xFF3D7BFF),
            title: 'الملف الشخصي',
            subtitle: 'عرض وتعديل معلوماتك الشخصية',
            destination: const ProfilePage(),
          ),
        ]),

        const SizedBox(height: 20),

        // ── الإعدادات ───────────────────────────────────────────────────────
        _SectionHeader(title: 'الإعدادات'),
        const SizedBox(height: 8),
        _SettingsCard(items: [
          _MoreItem(
            icon: Icons.settings_rounded,
            iconBg: const Color(0xFF4CAF50),
            title: 'الإعدادات',
            subtitle: 'إعدادات التطبيق والحساب',
          ),
          _MoreItem(
            icon: Icons.notifications_rounded,
            iconBg: const Color(0xFFFF5252),
            title: 'الإشعارات',
            subtitle: 'إدارة إشعاراتك',
            showDivider: true,
          ),
          _MoreItem(
            icon: Icons.language_rounded,
            iconBg: const Color(0xFF2196F3),
            title: 'اللغة',
            subtitle: 'تغيير لغة التطبيق',
            showDivider: true,
          ),
          _MoreItem(
            icon: Icons.dark_mode_rounded,
            iconBg: const Color(0xFFFF9800),
            title: 'المظهر',
            subtitle: 'التبديل للوضع الليلي',
            showDivider: true,
          ),
        ]),

        const SizedBox(height: 20),

        // ── الدعم والمساعدة ──────────────────────────────────────────────────
        _SectionHeader(title: 'الدعم والمساعدة'),
        const SizedBox(height: 8),
        _SettingsCard(items: [
          _MoreItem(
            icon: Icons.chat_bubble_rounded,
            iconBg: const Color(0xFF00BCD4),
            title: 'تواصل معنا',
            subtitle: 'تواصل مع فريق الدعم',
            destination: const ContactUsPage(),
          ),
          _MoreItem(
            icon: Icons.info_rounded,
            iconBg: const Color(0xFF9C27B0),
            title: 'عن التطبيق',
            subtitle: 'معلومات عن منصة مفاقر',
            showDivider: true,
            destination: const AboutAppPage(),
          ),
        ]),

        const SizedBox(height: 20),

        // ── القانونية ────────────────────────────────────────────────────────
        _SectionHeader(title: 'القانونية'),
        const SizedBox(height: 8),
        _SettingsCard(items: [
          _MoreItem(
            icon: Icons.shield_rounded,
            iconBg: const Color(0xFF4CAF50),
            title: 'سياسة الخصوصية',
            subtitle: 'كيف نحمي بياناتك',
          ),
          _MoreItem(
            icon: Icons.description_rounded,
            iconBg: const Color(0xFF2196F3),
            title: 'الشروط والأحكام',
            subtitle: 'شروط استخدام التطبيق',
            showDivider: true,
          ),
        ]),

        const SizedBox(height: 20),

        // ── أخرى ─────────────────────────────────────────────────────────────
        _SectionHeader(title: 'أخرى'),
        const SizedBox(height: 8),
        _SettingsCard(items: [
          _MoreItem(
            icon: Icons.star_rounded,
            iconBg: const Color(0xFFFFC107),
            title: 'قيّم التطبيق',
            subtitle: 'شاركنا رأيك في التطبيق',
          ),
          _MoreItem(
            icon: Icons.share_rounded,
            iconBg: const Color(0xFF009688),
            title: 'مشاركة التطبيق',
            subtitle: 'شارك التطبيق مع أصدقائك',
            showDivider: true,
          ),
          _MoreItem(
            icon: Icons.logout_rounded,
            iconBg: const Color(0xFFF44336),
            title: 'تسجيل الخروج',
            subtitle: 'الخروج من حسابك',
            showDivider: true,
            isDestructive: true,
          ),
        ]),

        const SizedBox(height: 28),

        // ── Footer ────────────────────────────────────────────────────────────
        const _Footer(),
      ],
    );
  }
}

// ─── Section Header ───────────────────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 4, bottom: 2),
      child: Text(
        title,
        textDirection: TextDirection.rtl,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w900,
          color: Color(0xFF1A1D2E),
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

// ─── Settings Card (grouped items) ───────────────────────────────────────────
class _SettingsCard extends StatelessWidget {
  final List<_MoreItem> items;
  const _SettingsCard({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: items.map((item) => _MoreTile(item: item)).toList(),
      ),
    );
  }
}

// ─── More Item Model ──────────────────────────────────────────────────────────
class _MoreItem {
  final IconData icon;
  final Color iconBg;
  final String title;
  final String subtitle;
  final bool showDivider;
  final bool isDestructive;
  final Widget? destination;

  const _MoreItem({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    this.showDivider = false,
    this.isDestructive = false,
    this.destination,
  });
}

// ─── More Tile ────────────────────────────────────────────────────────────────
class _MoreTile extends StatelessWidget {
  final _MoreItem item;
  const _MoreTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (item.showDivider)
          const Divider(
            height: 1,
            thickness: 0.8,
            color: Color(0xFFF0F0F4),
            indent: 70,
            endIndent: 16,
          ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {
              if (item.destination != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item.destination!),
                );
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                textDirection: TextDirection.rtl,
                children: [
                  // Icon container
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: item.iconBg,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(
                      item.icon,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Texts
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      textDirection: TextDirection.rtl,
                      children: [
                        Text(
                          item.title,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: item.isDestructive
                                ? const Color(0xFFF44336)
                                : const Color(0xFF1A1D2E),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.subtitle,
                          textDirection: TextDirection.rtl,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF9898A6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Arrow
                  const Icon(
                    Icons.chevron_left_rounded,
                    color: Color(0xFFCCCCD4),
                    size: 22,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Footer ───────────────────────────────────────────────────────────────────
class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Text(
          'منصة مفاقر التعليمية',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFFB0B0BE),
          ),
        ),
        SizedBox(height: 4),
        Text(
          'الإصدار 1.0.0',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Color(0xFFCCCCD4),
          ),
        ),
      ],
    );
  }
}

// ─── Bottom Navigation Bar ────────────────────────────────────────────────────
class _MoreBottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double barHeight = _clamp(width * 0.19, 76, 90);
    final double selectedBubble = _clamp(width * 0.20, 62, 76);
    final double iconSize = _clamp(width * 0.07, 22, 28);
    final double labelSize = _clamp(width * 0.034, 12, 14);

    // المزيد = index 0 (rightmost) → selected
    final items = <_NavItem>[
      const _NavItem(label: 'الرئيسية', icon: Icons.home_outlined),
      const _NavItem(label: 'المحادثات', icon: Icons.chat_bubble_outline_rounded),
      const _NavItem(label: 'اشتراكاتي', icon: Icons.subscriptions_outlined),
      const _NavItem(label: 'المزيد', icon: Icons.more_horiz_rounded),
    ];
    const int selectedIndex = 3; // المزيد active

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
                    final bool selected = selectedIndex == dataIndex;

                    return Expanded(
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
    required _NavItem item,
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
            child: Icon(item.icon, size: iconSize + 2, color: const Color(0xFF2AC8F2)),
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
    required _NavItem item,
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

class _NavItem {
  final String label;
  final IconData icon;
  const _NavItem({required this.label, required this.icon});
}
