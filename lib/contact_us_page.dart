import 'package:flutter/material.dart';

class ContactUsPage extends StatelessWidget {
  const ContactUsPage({super.key});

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
          title: const Text('تواصل معنا',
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
            _HeroSection(),
            SizedBox(height: 20),
            _ContactMethodsSection(),
            SizedBox(height: 24),
            _ContactFormSection(),
            SizedBox(height: 24),
            _WorkingHoursSection(),
            SizedBox(height: 24),
            _SocialSection(),
          ],
        ),
      ),
    );
  }
}

// ─── Hero ─────────────────────────────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF00BCD4), Color(0xFF00838F)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
              color: Color(0x2500BCD4), blurRadius: 20, offset: Offset(0, 8))
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
            child: const Icon(Icons.chat_rounded,
                color: Colors.white, size: 32),
          ),
          const SizedBox(height: 14),
          const Text('نحن هنا لمساعدتك',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Colors.white)),
          const SizedBox(height: 8),
          Text(
            'لديك سؤال أو استفسار؟ فريقنا جاهز للرد عليك\nفي أسرع وقت ممكن',
            textAlign: TextAlign.center,
            style:
                TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.85), height: 1.5),
          ),
        ],
      ),
    );
  }
}

// ─── Contact Methods ──────────────────────────────────────────────────────────
class _ContactMethodsSection extends StatelessWidget {
  const _ContactMethodsSection();

  static const _methods = [
    _ContactMethod(
      icon: Icons.email_rounded,
      color: Color(0xFF5552F2),
      title: 'البريد الإلكتروني',
      value: 'info@moafir.com',
      subtitle: 'نستجيب في غضون يوم',
    ),
    _ContactMethod(
      icon: Icons.phone_rounded,
      color: Color(0xFF4CAF50),
      title: 'الهاتف',
      value: '+966 XX XXX XXXX',
      subtitle: 'متاح من 9 صباحاً - 10 مساءً',
    ),
    _ContactMethod(
      icon: Icons.chat_rounded,
      color: Color(0xFF25D366),
      title: 'واتساب',
      value: '+966 XX XXX XXXX',
      subtitle: 'تواصل سريع على واتساب',
    ),
    _ContactMethod(
      icon: Icons.location_on_rounded,
      color: Color(0xFF9C27B0),
      title: 'العنوان',
      value: 'الرياض، المملكة العربية السعودية',
      subtitle: 'مقر منظمة التعليمية',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _methods
          .map((m) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _MethodTile(method: m),
              ))
          .toList(),
    );
  }
}

class _ContactMethod {
  final IconData icon;
  final Color color;
  final String title, value, subtitle;

  const _ContactMethod({
    required this.icon,
    required this.color,
    required this.title,
    required this.value,
    required this.subtitle,
  });
}

class _MethodTile extends StatelessWidget {
  final _ContactMethod method;
  const _MethodTile({required this.method});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
              color: Color(0x0D000000), blurRadius: 10, offset: Offset(0, 3))
        ],
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: method.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(method.icon, color: method.color, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              textDirection: TextDirection.rtl,
              children: [
                Text(method.title,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1A1D2E))),
                const SizedBox(height: 2),
                Text(method.value,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: method.color)),
                const SizedBox(height: 2),
                Text(method.subtitle,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF9898A6),
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Contact Form ─────────────────────────────────────────────────────────────
class _ContactFormSection extends StatelessWidget {
  const _ContactFormSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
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
          const Text('أرسل لنا رسالة',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1A1D2E))),
          const SizedBox(height: 16),
          _buildField('الاسم الكامل', 'أدخل اسمك الكامل', false),
          const SizedBox(height: 12),
          _buildField('البريد الإلكتروني', 'example@email.com', false),
          const SizedBox(height: 12),
          _buildField('الموضوع', 'موضوع الرسالة', false),
          const SizedBox(height: 12),
          _buildField('الرسالة', 'اكتب رسالتك هنا...', true),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.send_rounded, size: 18),
              label: const Text('إرسال الرسالة',
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w800)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5552F2),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildField(String label, String hint, bool multiLine) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            textDirection: TextDirection.rtl,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1D2E))),
        const SizedBox(height: 6),
        TextField(
          maxLines: multiLine ? 4 : 1,
          textDirection: TextDirection.rtl,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle:
                const TextStyle(color: Color(0xFFB0B0BE), fontSize: 13),
            filled: true,
            fillColor: const Color(0xFFF8F8FB),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFEEEEF2)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFEEEEF2)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: Color(0xFF5552F2), width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Working Hours ────────────────────────────────────────────────────────────
class _WorkingHoursSection extends StatelessWidget {
  const _WorkingHoursSection();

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
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.schedule_rounded,
                    color: Color(0xFFFF9800), size: 20),
              ),
              const SizedBox(width: 10),
              const Text('ساعات العمل',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1A1D2E))),
            ],
          ),
          const SizedBox(height: 14),
          _hourRow('السبت - الخميس', '9:00 صباحاً - 10:00 مساءً'),
          const SizedBox(height: 8),
          _hourRow('الجمعة', '2:00 مساءً - 10:00 مساءً'),
        ],
      ),
    );
  }

  Widget _hourRow(String day, String hours) => Row(
        textDirection: TextDirection.rtl,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(day,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1D2E))),
          Text(hours,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF9898A6))),
        ],
      );
}

// ─── Social ───────────────────────────────────────────────────────────────────
class _SocialSection extends StatelessWidget {
  const _SocialSection();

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
        children: [
          const Text('تابعنا على',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1A1D2E))),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _socialBtn(Icons.public, const Color(0xFF0A66C2), 'LinkedIn'),
              _socialBtn(Icons.play_circle_fill_rounded,
                  const Color(0xFFFF0000), 'YouTube'),
              _socialBtn(Icons.camera_alt_rounded,
                  const Color(0xFFE1306C), 'Instagram'),
              _socialBtn(Icons.messenger_outline_rounded,
                  const Color(0xFF1DA1F2), 'Twitter'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _socialBtn(IconData icon, Color color, String label) => Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withOpacity(0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 6),
          Text(label,
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF9898A6))),
        ],
      );
}
