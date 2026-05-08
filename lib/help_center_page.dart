import 'package:flutter/material.dart';

class HelpCenterPage extends StatefulWidget {
  const HelpCenterPage({super.key});
  @override
  State<HelpCenterPage> createState() => _HelpCenterPageState();
}

class _HelpCenterPageState extends State<HelpCenterPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  final _searchCtrl = TextEditingController();
  final Set<int> _expanded = {};

  static const _tabs = ['الكل', 'الحساب', 'المحاضرات', 'الاشتراكات'];
  static const _faqs = [
    _Faq('كيف أقوم بالتسجيل في المنصة؟', 'الحساب',
        'يمكنك التسجيل بالضغط على زر إنشاء حساب واتباع الخطوات البسيطة لإنشاء حسابك.'),
    _Faq('كيف يمكنني الاشتراك في المحاضرات؟', 'الاشتراكات',
        'توجه إلى قسم المحاضرات، اختر الدورة ثم اضغط اشترك الآن وأكمل عملية الدفع.'),
    _Faq('هل يمكنني تنزيل المحاضرات بدون إنترنت؟', 'المحاضرات',
        'نعم، يمكنك تحميل المحاضرات للمشاهدة دون اتصال عبر زر التحميل بجانب كل محاضرة.'),
    _Faq('كيف يمكنني تغيير كلمة المرور؟', 'الحساب',
        'اذهب إلى الملف الشخصي ثم الإعدادات ثم الأمان ثم تغيير كلمة المرور.'),
    _Faq('ما هي طرق الدفع المتاحة؟', 'الاشتراكات',
        'نقبل بطاقات Visa وMastercard والمحافظ الإلكترونية وخدمات الدفع الرقمي.'),
    _Faq('هل يمكنني استرداد المبلغ بعد الاشتراك؟', 'الاشتراكات',
        'نعم، يمكنك طلب استرداد المبلغ خلال 7 أيام من تاريخ الاشتراك.'),
    _Faq('كيف أتابع تقدمي الدراسي؟', 'المحاضرات',
        'يمكنك متابعة تقدمك من قسم تقدمي في الصفحة الرئيسية.'),
    _Faq('هل المحتوى متاح طوال العام؟', 'المحاضرات',
        'نعم، المحتوى يبقى متاحاً طوال فترة الاشتراك بدون أي قيود.'),
  ];

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: _tabs.length, vsync: this);
    _tabCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  List<_Faq> get _filtered {
    final tab = _tabs[_tabCtrl.index];
    final q = _searchCtrl.text.trim().toLowerCase();
    return _faqs.where((f) {
      final matchTab = tab == 'الكل' || f.cat == tab;
      final matchQ = q.isEmpty || f.q.toLowerCase().contains(q);
      return matchTab && matchQ;
    }).toList();
  }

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
          title: const Text('مركز المساعدة',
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
          children: [
            // Hero
            _heroCard(),
            const SizedBox(height: 18),
            // Search
            _searchBar(),
            const SizedBox(height: 18),
            // Support options
            ..._supportOptions(),
            const SizedBox(height: 24),
            // FAQ header
            const Text('الأسئلة الشائعة',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF1A1D2E))),
            const SizedBox(height: 12),
            // Tabs
            _faqTabs(),
            const SizedBox(height: 14),
            // FAQ items
            ..._filtered.asMap().entries.map((e) => _faqTile(e.key, e.value)),
            const SizedBox(height: 24),
            // CTA
            _ctaCard(),
          ],
        ),
      ),
    );
  }

  Widget _heroCard() => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF5552F2), Color(0xFF7B6EFF)],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
                color: Color(0x255552F2), blurRadius: 20, offset: Offset(0, 8))
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
              child: const Icon(Icons.help_outline_rounded,
                  color: Colors.white, size: 34),
            ),
            const SizedBox(height: 14),
            const Text('كيف يمكننا مساعدتك؟',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Colors.white)),
            const SizedBox(height: 8),
            Text('ابحث عن إجابات أو تواصل مع فريق الدعم',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 13, color: Colors.white.withOpacity(0.85))),
          ],
        ),
      );

  Widget _searchBar() => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
                color: Color(0x0D000000), blurRadius: 10, offset: Offset(0, 3))
          ],
        ),
        child: TextField(
          controller: _searchCtrl,
          onChanged: (_) => setState(() {}),
          textDirection: TextDirection.rtl,
          decoration: const InputDecoration(
            hintText: 'ابحث عن سؤال...',
            hintStyle: TextStyle(color: Color(0xFFB0B0BE), fontSize: 14),
            prefixIcon: Icon(Icons.search_rounded,
                color: Color(0xFFB0B0BE), size: 22),
            border: InputBorder.none,
            contentPadding:
                EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      );

  static const _opts = [
    (Icons.quiz_rounded, Color(0xFF5552F2), 'الأسئلة الشائعة',
        'إجابات سريعة للأسئلة الأكثر شيوعاً'),
    (Icons.chat_rounded, Color(0xFF00BCD4), 'الدردشة المباشرة',
        'تحدث مع فريق الدعم الآن'),
    (Icons.play_circle_rounded, Color(0xFFF44336), 'فيديوهات تعليمية',
        'شاهد كيفية استخدام المنصة المختلفة'),
    (Icons.menu_book_rounded, Color(0xFF9C27B0), 'دليل المستخدم',
        'دليل شامل لجميع مزايا المنصة'),
  ];

  List<Widget> _supportOptions() => _opts
      .map((o) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                      color: Color(0x0D000000),
                      blurRadius: 10,
                      offset: Offset(0, 3))
                ],
              ),
              child: Row(
                textDirection: TextDirection.rtl,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: o.$2.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(o.$1, color: o.$2, size: 26),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      textDirection: TextDirection.rtl,
                      children: [
                        Text(o.$3,
                            textDirection: TextDirection.rtl,
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF1A1D2E))),
                        const SizedBox(height: 3),
                        Text(o.$4,
                            textDirection: TextDirection.rtl,
                            style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF9898A6),
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_left_rounded,
                      color: Color(0xFFCCCCD4), size: 22),
                ],
              ),
            ),
          ))
      .toList();

  Widget _faqTabs() => Container(
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
                color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 2))
          ],
        ),
        child: TabBar(
          controller: _tabCtrl,
          indicator: BoxDecoration(
              color: const Color(0xFF5552F2),
              borderRadius: BorderRadius.circular(10)),
          indicatorSize: TabBarIndicatorSize.tab,
          labelColor: Colors.white,
          unselectedLabelColor: const Color(0xFF9898A6),
          labelStyle:
              const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
          unselectedLabelStyle:
              const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          dividerColor: Colors.transparent,
          tabs: _tabs.map((t) => Tab(text: t)).toList(),
        ),
      );

  Widget _faqTile(int idx, _Faq faq) {
    final exp = _expanded.contains(idx);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: exp
                  ? const Color(0xFF5552F2).withOpacity(0.4)
                  : Colors.transparent,
              width: 1.2),
          boxShadow: const [
            BoxShadow(
                color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 2))
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => setState(() =>
                exp ? _expanded.remove(idx) : _expanded.add(idx)),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFF5552F2).withOpacity(0.10),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(faq.cat,
                            style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF5552F2))),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(faq.q,
                            textDirection: TextDirection.rtl,
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1A1D2E))),
                      ),
                      const SizedBox(width: 8),
                      AnimatedRotation(
                        turns: exp ? 0.5 : 0,
                        duration: const Duration(milliseconds: 200),
                        child: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Color(0xFF9898A6),
                            size: 22),
                      ),
                    ],
                  ),
                  if (exp) ...[
                    const SizedBox(height: 10),
                    const Divider(
                        height: 1,
                        color: Color(0xFFF0F0F4),
                        thickness: 1),
                    const SizedBox(height: 10),
                    Text(faq.ans,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF6B6B7E),
                            height: 1.6)),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _ctaCard() => Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border:
              Border.all(color: const Color(0xFFEEEEF6), width: 1),
          boxShadow: const [
            BoxShadow(
                color: Color(0x0A000000),
                blurRadius: 10,
                offset: Offset(0, 3))
          ],
        ),
        child: Column(
          children: [
            const Text('لم تجد ما تبحث عنه؟',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF1A1D2E))),
            const SizedBox(height: 6),
            const Text('فريقنا جاهز لمساعدتك على مدار الساعة',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF9898A6),
                    fontWeight: FontWeight.w500)),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.support_agent_rounded, size: 20),
                label: const Text('تواصل مع الدعم',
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

class _Faq {
  final String q, cat, ans;
  const _Faq(this.q, this.cat, this.ans);
}
