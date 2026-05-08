import 'dart:math' as math;
import 'package:flutter/material.dart';

// ─── Profile Page ─────────────────────────────────────────────────────────────
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        appBar: _ProfileAppBar(),
        body: _ProfileBody(),
      ),
    );
  }
}

// ─── AppBar ───────────────────────────────────────────────────────────────────
class _ProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => const Size.fromHeight(62);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF8F8F9),
      elevation: 0,
      centerTitle: false,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          textDirection: TextDirection.ltr,
          children: [
            // Left icons
            Row(
              children: [
                _iconBtn(Icons.menu_rounded),
                const SizedBox(width: 8),
                _iconBtn(Icons.dark_mode_outlined),
                const SizedBox(width: 8),
                _notifBtn(),
                const SizedBox(width: 8),
                _profileAvatar(),
              ],
            ),
            const Spacer(),
            // Title
            const Text(
              'ملف الشخصي',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: Color(0xFF1A1D2E),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFF4E5BF4), Color(0xFF22C7A4)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              alignment: Alignment.center,
              child: const Text(
                'i',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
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

  Widget _iconBtn(IconData icon) => Container(
        width: 42,
        height: 42,
        decoration: const BoxDecoration(
          color: Color(0xFFF1F1F4),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: const Color(0xFF1A1D2E), size: 22),
      );

  Widget _notifBtn() => Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              color: Color(0xFFF1F1F4),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.notifications_none_rounded,
              color: Color(0xFF1A1D2E),
              size: 22,
            ),
          ),
          Positioned(
            right: -1,
            top: -1,
            child: Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: const Color(0xFFFF7A2D),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              alignment: Alignment.center,
              child: const Text(
                '2',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      );

  Widget _profileAvatar() => Container(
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
        alignment: Alignment.center,
        child: const Text(
          'i',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
}

// ─── Body ─────────────────────────────────────────────────────────────────────
class _ProfileBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
      child: Column(
        children: [
          // ── بطاقة الملف الشخصي ───────────────────────────────────────────
          _ProfileCard(),
          const SizedBox(height: 20),
          // ── منطقة الخطر ──────────────────────────────────────────────────
          _DangerZoneCard(),
        ],
      ),
    );
  }
}

// ─── Profile Card ─────────────────────────────────────────────────────────────
class _ProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0E000000),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Avatar
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF4E5BF4), Color(0xFF22C7A4)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x22000000),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Text(
                  'أ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              // Camera icon
              Positioned(
                bottom: 2,
                left: 2,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: const Color(0xFF5552F2),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(
                    Icons.camera_alt_rounded,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Name
          const Text(
            'أحمد محمد علي',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: Color(0xFF1A1D2E),
            ),
          ),
          const SizedBox(height: 6),
          // Join date
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(
                Icons.calendar_today_rounded,
                size: 13,
                color: Color(0xFF9898A6),
              ),
              SizedBox(width: 4),
              Text(
                'انضم في يناير 2024',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF9898A6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // QR Code
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x12000000),
                  blurRadius: 16,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: CustomPaint(
              size: const Size(160, 160),
              painter: _QrCodePainter(),
            ),
          ),
          const SizedBox(height: 24),
          // Edit button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5552F2),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'تعديل الملف',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── QR Code Painter ──────────────────────────────────────────────────────────
class _QrCodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1A1D2E)
      ..style = PaintingStyle.fill;

    final cell = size.width / 10;

    // QR pattern - a simplified but realistic QR code look
    final pattern = [
      // Top-left finder
      [1,1,1,1,1,1,1, 0, 0,0],
      [1,0,0,0,0,0,1, 0, 1,0],
      [1,0,1,1,1,0,1, 0, 0,1],
      [1,0,1,1,1,0,1, 0, 1,0],
      [1,0,1,1,1,0,1, 0, 0,0],
      [1,0,0,0,0,0,1, 0, 1,1],
      [1,1,1,1,1,1,1, 0, 0,1],
      [0,0,0,0,0,0,0, 0, 1,0],
      [0,1,1,0,1,0,1, 1, 0,0],
      [1,0,0,1,0,1,0, 0, 1,1],
    ];

    for (int row = 0; row < pattern.length; row++) {
      for (int col = 0; col < pattern[row].length; col++) {
        if (pattern[row][col] == 1) {
          final rect = RRect.fromRectAndRadius(
            Rect.fromLTWH(
              col * cell + 1,
              row * cell + 1,
              cell - 2,
              cell - 2,
            ),
            const Radius.circular(2),
          );
          canvas.drawRRect(rect, paint);
        }
      }
    }

    // Bottom-right finder
    final brPattern = [
      [1,1,1,1,1,1,1],
      [1,0,0,0,0,0,1],
      [1,0,1,1,1,0,1],
      [1,0,1,1,1,0,1],
      [1,0,1,1,1,0,1],
      [1,0,0,0,0,0,1],
      [1,1,1,1,1,1,1],
    ];

    for (int row = 0; row < brPattern.length; row++) {
      for (int col = 0; col < brPattern[row].length; col++) {
        if (brPattern[row][col] == 1) {
          final rect = RRect.fromRectAndRadius(
            Rect.fromLTWH(
              (col + 3) * cell + 1,
              (row + 3) * cell + 1,
              cell - 2,
              cell - 2,
            ),
            const Radius.circular(2),
          );
          canvas.drawRRect(rect, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─── Danger Zone Card ─────────────────────────────────────────────────────────
class _DangerZoneCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFFFE0E0), width: 1.2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'منطقة الخطر',
            textDirection: TextDirection.rtl,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w900,
              color: Color(0xFFF44336),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFF44336), width: 1.5),
                foregroundColor: const Color(0xFFF44336),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                backgroundColor: const Color(0xFFFFF5F5),
              ),
              child: const Text(
                'تسجيل الخروج من جميع الأجهزة',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
