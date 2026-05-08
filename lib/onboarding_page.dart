import 'package:flutter/material.dart';

// ─── Onboarding Page ──────────────────────────────────────────────────────────
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _ctrl = PageController();
  int _current = 0;

  static const _pages = [
    _OnboardData(
      emoji: '🎓',
      title: 'عافر للنجاح',
      subtitle:
          'رحلتك التعليمية تبدأ هنا. نظام متكامل لتحقيق\nأهدافك الدراسية بسهولة وفعالية',
      gradientA: Color(0xFFD8E8FF),
      gradientB: Color(0xFFE8D8FF),
      gradientC: Color(0xFFC8F0E8),
    ),
    _OnboardData(
      emoji: '⏰',
      title: 'نظم وقتك',
      subtitle:
          'خطط دروسك ومهامك اليومية بذكاء. تتبع تقدمك\nوحقق إنجازاتك خطوة بخطوة',
      gradientA: Color(0xFFFFE8D8),
      gradientB: Color(0xFFFFD8E8),
      gradientC: Color(0xFFE8D8FF),
    ),
    _OnboardData(
      emoji: '🏆',
      title: 'تحدى نفسك',
      subtitle:
          'اختبارات تفاعلية، مكافآت محفزة، وتحديات ممتعة\nتجعل التعلم تجربة فريدة',
      gradientA: Color(0xFFFFD8F0),
      gradientB: Color(0xFFE8D8FF),
      gradientC: Color(0xFFD8E8FF),
    ),
  ];

  void _next() {
    if (_current < _pages.length - 1) {
      _ctrl.nextPage(
          duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
    } else {
      _goToLogin();
    }
  }

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final page = _pages[_current];
    final isLast = _current == _pages.length - 1;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [page.gradientA, page.gradientB, page.gradientC],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
          child: SafeArea(
            child: Stack(
              children: [
                // Skip button
                Positioned(
                  top: 14,
                  left: 20,
                  child: TextButton(
                    onPressed: _goToLogin,
                    child: const Text(
                      'تخطى',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF6B6B8E),
                      ),
                    ),
                  ),
                ),
                // PageView
                PageView.builder(
                  controller: _ctrl,
                  itemCount: _pages.length,
                  onPageChanged: (i) => setState(() => _current = i),
                  itemBuilder: (_, i) => _OnboardSlide(data: _pages[i]),
                ),
                // Bottom controls
                Positioned(
                  left: 24,
                  right: 24,
                  bottom: 40,
                  child: Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      // Main button
                      Expanded(
                        child: GestureDetector(
                          onTap: _next,
                          child: Container(
                            height: 54,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF6B5EFF), Color(0xFFFF8A5B)],
                                begin: Alignment.centerRight,
                                end: Alignment.centerLeft,
                              ),
                              borderRadius: BorderRadius.circular(99),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x356B5EFF),
                                  blurRadius: 16,
                                  offset: Offset(0, 6),
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              isLast ? 'ابدأ الآن' : 'التالي ‹',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Arrow circle
                      GestureDetector(
                        onTap: _next,
                        child: Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.7),
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: Colors.white.withOpacity(0.9), width: 1.5),
                          ),
                          child: const Icon(
                            Icons.chevron_right_rounded,
                            color: Color(0xFF6B5EFF),
                            size: 28,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Dots
                Positioned(
                  bottom: 110,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _pages.length,
                      (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: i == _current ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: i == _current
                              ? const Color(0xFF6B5EFF)
                              : const Color(0xFF6B5EFF).withOpacity(0.25),
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Onboard Slide ────────────────────────────────────────────────────────────
class _OnboardSlide extends StatelessWidget {
  final _OnboardData data;
  const _OnboardSlide({required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 60),
          // Emoji circle
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.65),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 30,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Center(
              child: Text(
                data.emoji,
                style: const TextStyle(fontSize: 70),
              ),
            ),
          ),
          const SizedBox(height: 44),
          // Title
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: Color(0xFF1A1D2E),
              height: 1.1,
            ),
          ),
          const SizedBox(height: 16),
          // Subtitle
          Text(
            data.subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF6B6B8E),
              height: 1.7,
            ),
          ),
          const SizedBox(height: 120),
        ],
      ),
    );
  }
}

// ─── Data Model ───────────────────────────────────────────────────────────────
class _OnboardData {
  final String emoji, title, subtitle;
  final Color gradientA, gradientB, gradientC;

  const _OnboardData({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.gradientA,
    required this.gradientB,
    required this.gradientC,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
// ─── Login Page ───────────────────────────────────────────────────────────────
// ─────────────────────────────────────────────────────────────────────────────
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isNewUser = false;
  bool _obscurePass = true;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFD8E8FF), Color(0xFFE8D8FF), Color(0xFFC8F0E8)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: Column(
                  children: [
                    // Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.92),
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x18000000),
                            blurRadius: 30,
                            offset: Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Avatar
                          Container(
                            width: 72,
                            height: 72,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [Color(0xFF5552F2), Color(0xFF22C7A4)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: const Icon(Icons.school_rounded,
                                color: Colors.white, size: 38),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'مرحباً بك',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF1A1D2E),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'سجل دخولك للمتابعة',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF9898A6),
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Tabs
                          _buildTabs(),
                          const SizedBox(height: 20),
                          // Phone/Email field
                          _buildField(
                            label: 'البريد الإلكتروني أو رقم الهاتف',
                            hint: 'XXXXXXXXXX',
                            icon: Icons.phone_rounded,
                            obscure: false,
                          ),
                          const SizedBox(height: 14),
                          // Password field
                          _buildPasswordField(),
                          const SizedBox(height: 10),
                          // Forgot password
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero),
                              child: const Text(
                                'نسيت كلمة المرور؟',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF5552F2),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Login button
                          _buildLoginBtn(),
                          const SizedBox(height: 12),
                          // Guest button
                          _buildGuestBtn(),
                          const SizedBox(height: 18),
                          // Divider
                          Row(
                            children: [
                              Expanded(
                                  child: Divider(
                                      color: Colors.grey.shade200,
                                      thickness: 1)),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                child: Text(
                                  'أو سجل دخولك عبر',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF9898A6),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Divider(
                                      color: Colors.grey.shade200,
                                      thickness: 1)),
                            ],
                          ),
                          const SizedBox(height: 16),
                          // Social buttons
                          _buildSocialRow(),
                          const SizedBox(height: 18),
                          // Back home
                          TextButton.icon(
                            onPressed: () => Navigator.maybePop(context),
                            icon: const Icon(Icons.arrow_back_rounded,
                                size: 16, color: Color(0xFF9898A6)),
                            label: const Text(
                              'العودة للصفحة الرئيسية',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF9898A6),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          _tabItem('طالب جديد', !_isNewUser),
          _tabItem('أنشئ حساب جديد', _isNewUser),
        ],
      ),
    );
  }

  Widget _tabItem(String label, bool active) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _isNewUser = label == 'أنشئ حساب جديد'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            boxShadow: active
                ? const [
                    BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 6,
                        offset: Offset(0, 2))
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: active ? const Color(0xFF5552F2) : const Color(0xFF9898A6),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required String label,
    required String hint,
    required IconData icon,
    required bool obscure,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            textDirection: TextDirection.rtl,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1D2E))),
        const SizedBox(height: 8),
        TextField(
          textDirection: TextDirection.rtl,
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFFCCCCD8), fontSize: 13),
            suffixIcon:
                Icon(icon, color: const Color(0xFFCCCCD8), size: 20),
            filled: true,
            fillColor: const Color(0xFFF8F8FC),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFEEEEF4)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFEEEEF4)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:
                  const BorderSide(color: Color(0xFF5552F2), width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('كلمة المرور',
            textDirection: TextDirection.rtl,
            style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1D2E))),
        const SizedBox(height: 8),
        TextField(
          textDirection: TextDirection.rtl,
          obscureText: _obscurePass,
          decoration: InputDecoration(
            hintText: '••••••••',
            hintStyle: const TextStyle(color: Color(0xFFCCCCD8), fontSize: 16),
            suffixIcon: Icon(Icons.lock_outline_rounded,
                color: const Color(0xFFCCCCD8), size: 20),
            prefixIcon: GestureDetector(
              onTap: () => setState(() => _obscurePass = !_obscurePass),
              child: Icon(
                _obscurePass
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: const Color(0xFFCCCCD8),
                size: 20,
              ),
            ),
            filled: true,
            fillColor: const Color(0xFFF8F8FC),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFEEEEF4)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFEEEEF4)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:
                  const BorderSide(color: Color(0xFF5552F2), width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoginBtn() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        height: 54,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF5552F2), Color(0xFFFF8C5B)],
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
                color: Color(0x355552F2), blurRadius: 16, offset: Offset(0, 6))
          ],
        ),
        alignment: Alignment.center,
        child: const Text(
          'تسجيل الدخول',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }

  Widget _buildGuestBtn() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFEEEEF4), width: 1.5),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person_outline_rounded,
                color: Color(0xFF6B6B8E), size: 20),
            SizedBox(width: 8),
            Text(
              'الدخول كزائر',
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1D2E)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _socialBtn('X', const Color(0xFF000000)),
        const SizedBox(width: 16),
        _socialBtn('f', const Color(0xFF1877F2)),
        const SizedBox(width: 16),
        _socialBtn('G', const Color(0xFFEA4335)),
      ],
    );
  }

  Widget _socialBtn(String label, Color color) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 56,
        height: 46,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFEEEEF4), width: 1.5),
          boxShadow: const [
            BoxShadow(
                color: Color(0x0A000000), blurRadius: 6, offset: Offset(0, 2))
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w900,
            color: color,
          ),
        ),
      ),
    );
  }
}
