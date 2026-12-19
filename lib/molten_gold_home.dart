import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/utils/url_helper.dart';

const _bg = Color(0xFF0A0A08);
const _goldA = Color(0xFFD97706);
const _goldB = Color(0xFFFACC15);
const _ink = Color(0xFFF8F7F2);
const _muted = Color(0xFFC9BFA5);
const _goldGrad = LinearGradient(colors: [_goldA, _goldB]);

TextStyle _t(double size, FontWeight w, [Color c = _ink]) =>
    GoogleFonts.poppins(fontSize: size, fontWeight: w, color: c, height: 1.25);

Widget _goldText(String text, double size, FontWeight w) => ShaderMask(
  shaderCallback: (r) => _goldGrad.createShader(r),
  child: Text(text, style: _t(size, w, Colors.white)),
);

class MoltenGoldHome extends StatefulWidget {
  const MoltenGoldHome({super.key});
  @override
  State<MoltenGoldHome> createState() => _MoltenGoldHomeState();
}

class _MoltenGoldHomeState extends State<MoltenGoldHome> {
  final _scroll = ScrollController();
  final _keys = <String, GlobalKey>{
    for (final s in [
      'home',
      'about',
      'education',
      'skills',
      'projects',
      'experience',
      'resume',
      'contact',
    ])
      s: GlobalKey(),
  };

  void _go(String s) {
    final ctx = _keys[s]?.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
        alignment: 0.02,
      );
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final mobile = w < 760;
    final pad = mobile ? 16.0 : math.min(72.0, w * 0.07);
    Widget section(String key, Widget child) => Container(
      key: _keys[key],
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(pad, 34, pad, 10),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: child,
        ),
      ),
    );

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          const Positioned.fill(child: _GoldGlows()),
          CustomScrollView(
            controller: _scroll,
            slivers: [
              SliverToBoxAdapter(
                child: _Nav(mobile: mobile, pad: pad, go: _go),
              ),
              SliverToBoxAdapter(
                child: section('home', _Hero(mobile: mobile, go: _go)),
              ),
              SliverToBoxAdapter(
                child: section('stats', _Stats(mobile: mobile)),
              ),
              SliverToBoxAdapter(child: section('about', const _About())),
              SliverToBoxAdapter(
                child: section('education', const _Education()),
              ),
              SliverToBoxAdapter(
                child: section('projects', _Projects(mobile: mobile)),
              ),
              SliverToBoxAdapter(child: section('skills', const _Skills())),
              SliverToBoxAdapter(
                child: section('experience', const _Experience()),
              ),
              SliverToBoxAdapter(child: section('resume', const _Resume())),
              SliverToBoxAdapter(child: section('contact', const _Contact())),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(pad, 18, pad, mobile ? 96 : 34),
                  child: Text(
                    'Fahad Riaz · Software Engineer & Mobile App Developer',
                    textAlign: TextAlign.center,
                    style: _t(11, FontWeight.w500, const Color(0xFF8A7C5C)),
                  ),
                ),
              ),
            ],
          ),
          if (mobile)
            Positioned(
              left: 14,
              right: 14,
              bottom: 12,
              child: _BottomNav(go: _go),
            ),
        ],
      ),
    );
  }
}

class _GoldGlows extends StatelessWidget {
  const _GoldGlows();
  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: Stack(
      children: [
        Positioned(
          top: -160,
          right: -120,
          child: Container(
            width: 460,
            height: 460,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [_goldA.withValues(alpha: 0.34), Colors.transparent],
              ),
            ),
          ),
        ),
        Positioned(
          top: 720,
          left: -180,
          child: Container(
            width: 420,
            height: 420,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [_goldB.withValues(alpha: 0.13), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class _Glass extends StatelessWidget {
  const _Glass({required this.child, this.padding = const EdgeInsets.all(18)});
  final Widget child;
  final EdgeInsets padding;
  @override
  Widget build(BuildContext context) => Container(
    padding: padding,
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.055),
      border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(color: Colors.black54, blurRadius: 28, offset: Offset(0, 16)),
      ],
    ),
    child: child,
  );
}

class _Eyebrow extends StatelessWidget {
  const _Eyebrow(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: _goldText(text.toUpperCase(), 11, FontWeight.w900),
  );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.eyebrow, this.title);
  final String eyebrow;
  final String title;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Eyebrow(eyebrow),
      Text(title, style: _t(28, FontWeight.w800)),
      const SizedBox(height: 16),
    ],
  );
}

class _Nav extends StatelessWidget {
  const _Nav({required this.mobile, required this.pad, required this.go});
  final bool mobile;
  final double pad;
  final void Function(String) go;
  @override
  Widget build(BuildContext context) {
    const links = [
      ('About', 'about'),
      ('Education', 'education'),
      ('Skills', 'skills'),
      ('Projects', 'projects'),
      ('Experience', 'experience'),
      ('Resume', 'resume'),
    ];
    return Padding(
      padding: EdgeInsets.fromLTRB(pad, 14, pad, 4),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Container(
            padding: const EdgeInsets.fromLTRB(18, 8, 8, 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.07),
              border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Row(
              children: [
                InkWell(
                  onTap: () => go('home'),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Fahad ', style: _t(15, FontWeight.w800)),
                      _goldText('Riaz', 15, FontWeight.w800),
                    ],
                  ),
                ),
                const Spacer(),
                if (!mobile)
                  for (final l in links)
                    TextButton(
                      onPressed: () => go(l.$2),
                      child: Text(
                        l.$1,
                        style: _t(12, FontWeight.w600, const Color(0xFFCFD2DC)),
                      ),
                    ),
                const SizedBox(width: 6),
                _GoldButton(
                  mobile ? 'Hire me ↗' : 'Get in touch ↗',
                  onTap: () => go('contact'),
                  small: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GoldButton extends StatelessWidget {
  const _GoldButton(this.label, {required this.onTap, this.small = false});
  final String label;
  final VoidCallback onTap;
  final bool small;
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      gradient: _goldGrad,
      borderRadius: BorderRadius.circular(99),
      boxShadow: [
        BoxShadow(
          color: _goldA.withValues(alpha: 0.45),
          blurRadius: 24,
          offset: const Offset(0, 10),
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(99),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: small ? 15 : 20,
            vertical: small ? 9 : 13,
          ),
          child: Text(
            label,
            style: _t(
              small ? 12 : 13,
              FontWeight.w900,
              const Color(0xFF14100A),
            ),
          ),
        ),
      ),
    ),
  );
}

class _GhostButton extends StatelessWidget {
  const _GhostButton(this.label, {required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => OutlinedButton(
    onPressed: onTap,
    style: OutlinedButton.styleFrom(
      foregroundColor: _ink,
      side: BorderSide(color: Colors.white.withValues(alpha: 0.32)),
      backgroundColor: Colors.white.withValues(alpha: 0.05),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
    ),
    child: Text(label, style: _t(13, FontWeight.w800)),
  );
}

class _Hero extends StatelessWidget {
  const _Hero({required this.mobile, required this.go});
  final bool mobile;
  final void Function(String) go;
  @override
  Widget build(BuildContext context) {
    final text = Column(
      crossAxisAlignment: mobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        const _OpenToWorkPill(),
        const SizedBox(height: 16),
        Wrap(
          alignment: mobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            Text('Fahad ', style: _t(mobile ? 40 : 58, FontWeight.w900)),
            _goldText('Riaz', mobile ? 40 : 58, FontWeight.w900),
          ],
        ),
        const SizedBox(height: 4),
        _goldText(
          'Software Engineer & Mobile App Developer',
          mobile ? 16 : 19,
          FontWeight.w900,
        ),
        const SizedBox(height: 12),
        Text(
          'Building real software, not just demo apps. Flutter systems shipped live — mobile, web and backend — with Supabase and Firebase.',
          textAlign: mobile ? TextAlign.center : TextAlign.start,
          style: _t(14, FontWeight.w500, _muted).copyWith(height: 1.65),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: mobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            _GoldButton('View projects ↗', onTap: () => go('projects')),
            _GhostButton(
              'Download resume',
              onTap: () => UrlHelper.downloadResume(),
            ),
          ],
        ),
      ],
    );
    if (mobile) {
      return Column(
        children: [const _Profile(), const SizedBox(height: 26), text],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(flex: 11, child: text),
        const SizedBox(width: 24),
        const Expanded(flex: 9, child: _Profile()),
      ],
    );
  }
}

class _OpenToWorkPill extends StatefulWidget {
  const _OpenToWorkPill();
  @override
  State<_OpenToWorkPill> createState() => _OpenToWorkPillState();
}

class _OpenToWorkPillState extends State<_OpenToWorkPill>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      border: Border.all(color: _goldB.withValues(alpha: 0.6)),
      borderRadius: BorderRadius.circular(99),
      color: _goldB.withValues(alpha: 0.06),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _c,
          builder: (_, __) => Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _goldB,
              boxShadow: [
                BoxShadow(
                  color: _goldB.withValues(alpha: 0.35 + _c.value * 0.6),
                  blurRadius: 6 + _c.value * 8,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text('Open to Work', style: _t(11, FontWeight.w800, _goldB)),
      ],
    ),
  );
}

class _Profile extends StatefulWidget {
  const _Profile();
  @override
  State<_Profile> createState() => _ProfileState();
}

class _ProfileState extends State<_Profile>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 14),
  )..repeat();
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _chip(String label, double delay) => AnimatedBuilder(
    animation: _c,
    builder: (_, child) => Transform.translate(
      offset: Offset(0, math.sin((_c.value + delay) * math.pi * 2) * 5),
      child: child,
    ),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF14100A).withValues(alpha: 0.94),
        border: Border.all(color: _goldB.withValues(alpha: 0.6)),
        borderRadius: BorderRadius.circular(99),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Text(
        label,
        style: _t(10, FontWeight.w900, const Color(0xFFFDE68A)),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 760;
    final size = mobile ? 196.0 : 228.0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size + 96,
          height: size + 44,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Container(
                width: size + 60,
                height: size + 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      _goldB.withValues(alpha: 0.34),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              AnimatedBuilder(
                animation: _c,
                builder: (_, child) => Transform.translate(
                  offset: Offset(0, math.sin(_c.value * math.pi * 2) * 7),
                  child: child,
                ),
                child: SizedBox(
                  width: size,
                  height: size,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: AnimatedBuilder(
                          animation: _c,
                          builder: (_, __) => Transform.rotate(
                            angle: -_c.value * math.pi * 2,
                            child: CustomPaint(painter: _DashedRingPainter()),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.all(13),
                          child: AnimatedBuilder(
                            animation: _c,
                            builder: (_, __) => Transform.rotate(
                              angle: _c.value * math.pi * 2,
                              child: Container(
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: SweepGradient(
                                    colors: [
                                      _goldB,
                                      _goldA,
                                      Color(0xFFFFF7CC),
                                      Color(0xFFB45309),
                                      _goldB,
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0x66D97706),
                                      blurRadius: 44,
                                      offset: Offset(0, 20),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: _bg, width: 3),
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/images/profile.jpg',
                                fit: BoxFit.cover,
                                alignment: Alignment.topCenter,
                                errorBuilder: (_, __, ___) => Container(
                                  color: const Color(0xFF2B2110),
                                  alignment: Alignment.center,
                                  child: const Icon(
                                    Icons.person,
                                    color: _goldB,
                                    size: 64,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: -34,
                        top: 24,
                        child: _chip('Flutter', 0),
                      ),
                      Positioned(
                        right: -40,
                        top: 62,
                        child: _chip('Supabase', 0.33),
                      ),
                      // Firebase sits beside the ring, clear of the name card.
                      Positioned(
                        left: -30,
                        bottom: 34,
                        child: _chip('Firebase', 0.66),
                      ),
                      Positioned(
                        right: -8,
                        bottom: 12,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: _goldGrad,
                            borderRadius: BorderRadius.circular(99),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black54,
                                blurRadius: 18,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 6,
                            ),
                            child: Text(
                              '✓ Govt. Certified',
                              style: _t(
                                10,
                                FontWeight.w900,
                                const Color(0xFF14100A),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        _Glass(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Fahad Riaz', style: _t(15, FontWeight.w800)),
              const SizedBox(height: 2),
              Text(
                'BS Software Engineering · University of Gujrat',
                style: _t(11, FontWeight.w500, _muted),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DashedRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = _goldB.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    final rect = Offset.zero & size;
    const dashes = 42;
    for (var i = 0; i < dashes; i++) {
      final start = (i / dashes) * math.pi * 2;
      canvas.drawArc(
        rect.deflate(1),
        start,
        math.pi * 2 / dashes * 0.55,
        false,
        paint,
      );
    }
    final dotPaint = Paint()..color = _goldB;
    canvas.drawCircle(Offset(size.width / 2, 1), 4.5, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Stats extends StatefulWidget {
  const _Stats({required this.mobile});
  final bool mobile;
  @override
  State<_Stats> createState() => _StatsState();
}

class _StatsState extends State<_Stats> {
  int _page = 0;
  static const _items = [
    ('Live', 'Systems deployed on web & Android'),
    ('3.38', 'BS Software Engineering CGPA'),
    ('Govt.', 'Certified Flutter Developer · PSDI'),
    ('A+', 'Final Year Project · MessMaster'),
  ];

  Widget _card((String, String) it) => _Glass(
    padding: const EdgeInsets.all(15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _goldText(it.$1, 20, FontWeight.w900),
        const SizedBox(height: 4),
        Text(it.$2, style: _t(11, FontWeight.w500, _muted)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    if (!widget.mobile) {
      return Row(
        children: [
          for (var i = 0; i < _items.length; i++) ...[
            if (i > 0) const SizedBox(width: 12),
            Expanded(child: SizedBox(height: 104, child: _card(_items[i]))),
          ],
        ],
      );
    }
    return Column(
      children: [
        SizedBox(
          height: 104,
          child: PageView.builder(
            controller: PageController(viewportFraction: 0.72),
            itemCount: _items.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.only(right: 10),
              child: _card(_items[i]),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < _items.length; i++)
              Container(
                width: i == _page ? 18 : 7,
                height: 7,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: i == _page ? _goldB : _goldB.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _About extends StatelessWidget {
  const _About();
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const _SectionTitle('About', 'Real systems, shipped.'),
      _Glass(
        padding: const EdgeInsets.all(20),
        child: Text(
          'I build complete Flutter systems — mobile, web and backend — and ship them live. From a school LMS with three dashboards and PDF fee bills, to inventory pipelines and a hostel mess system graded A+ as my Final Year Project, my work runs in the real world, not just in demos. Government-certified Flutter developer (PSDI), BS Software Engineering, University of Gujrat.',
          style: _t(
            13.5,
            FontWeight.w500,
            const Color(0xFFE7DFCA),
          ).copyWith(height: 1.75),
        ),
      ),
    ],
  );
}

class _Education extends StatelessWidget {
  const _Education();

  static const _items = [
    (
      '2022 – 2026',
      'BS Software Engineering',
      'University of Gujrat',
      'Final Year Project MessMaster graded A+. Strong final-year results including AI and Data Science.',
      '3.38',
      'CGPA',
      ['FYP · A+', 'Flutter', 'DSA · OOP · DBMS'],
    ),
    (
      '2020 – 2022',
      'FSc Pre-Engineering',
      'Gift College, Hafizabad',
      'BISE Gujranwala. The mathematics and physics base behind the engineering degree.',
      '961',
      'MARKS',
      <String>[],
    ),
    (
      '2018 – 2020',
      'Matric Science',
      'Govt High School No. 1, Hafizabad',
      'BISE Gujranwala. Where the journey started.',
      '946',
      'MARKS',
      <String>[],
    ),
    (
      '2026 · CERTIFICATIONS',
      'Government Certified Flutter Developer',
      'PSDI — Cross-Platform Apps with Flutter (Jun 2026)',
      'Plus Creattorz Flutter Mobile App Development certification (Sep 2026).',
      '',
      '',
      ['PSDI · Govt.', 'Creattorz'],
    ),
  ];

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const _SectionTitle(
        'Educational Journey',
        'From Hafizabad to software engineer.',
      ),
      Stack(
        children: [
          Positioned(
            left: 5,
            top: 10,
            bottom: 10,
            child: Container(
              width: 2,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [_goldB, _goldA, _goldA.withValues(alpha: 0.25)],
                ),
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: Column(
              children: [
                for (var i = 0; i < _items.length; i++) ...[
                  if (i > 0) const SizedBox(height: 14),
                  _eduCard(_items[i]),
                ],
              ],
            ),
          ),
        ],
      ),
    ],
  );

  Widget _eduCard(
    (String, String, String, String, String, String, List<String>) it,
  ) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _Glass(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(it.$1, style: _t(10, FontWeight.w900, _goldB)),
                    const SizedBox(height: 4),
                    Text(it.$2, style: _t(16, FontWeight.w800)),
                    const SizedBox(height: 2),
                    Text(
                      it.$3,
                      style: _t(12, FontWeight.w700, const Color(0xFFE7DFCA)),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      it.$4,
                      style: _t(
                        11.5,
                        FontWeight.w500,
                        _muted,
                      ).copyWith(height: 1.6),
                    ),
                    if (it.$7.isNotEmpty) ...[
                      const SizedBox(height: 9),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [for (final c in it.$7) _miniChip(c)],
                      ),
                    ],
                  ],
                ),
              ),
              if (it.$5.isNotEmpty) ...[
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: _goldB.withValues(alpha: 0.1),
                    border: Border.all(color: _goldB.withValues(alpha: 0.5)),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _goldText(it.$5, 17, FontWeight.w900),
                      Text(it.$6, style: _t(8, FontWeight.w800, _muted)),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        Positioned(
          left: -28,
          top: 20,
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(colors: [_goldB, _goldA]),
              border: Border.all(color: _bg, width: 2),
              boxShadow: [
                BoxShadow(color: _goldB.withValues(alpha: 0.8), blurRadius: 12),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

Widget _miniChip(String label) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
  decoration: BoxDecoration(
    color: _goldB.withValues(alpha: 0.06),
    border: Border.all(color: _goldB.withValues(alpha: 0.45)),
    borderRadius: BorderRadius.circular(99),
  ),
  child: Text(label, style: _t(10, FontWeight.w800, const Color(0xFFFDE68A))),
);

class _Project {
  const _Project(
    this.tag,
    this.name,
    this.badge,
    this.desc,
    this.tiles,
    this.liveUrl,
    this.githubUrl,
  );
  final String tag;
  final String name;
  final String badge;
  final String desc;
  final List<String> tiles;
  final String liveUrl;
  final String githubUrl;
}

const _projects = [
  _Project(
    'FULL-STACK · 01',
    'Phintech — School LMS',
    'LIVE',
    'Admin, Teacher & Student dashboards, fees PDF bills, reports and notifications.',
    ['3 dashboards · one theme', 'Supabase · RLS · Notifications'],
    'https://phintech-school-lms.web.app',
    'https://github.com/fahadRiaz008/phintech',
  ),
  _Project(
    'FLUTTER WEB · 02',
    'Inventory Management',
    'LIVE',
    'Stock, purchase orders and sales orders with animated UI.',
    ['Purchase → Received pipeline', 'Sales → Delivered pipeline'],
    'https://fahadriaz008.github.io/inventory-management-system/',
    'https://github.com/fahadRiaz008/inventory-management-system',
  ),
  _Project(
    'FINAL YEAR PROJECT · 03',
    'MessMaster',
    'FYP · A+',
    'Hostel mess system for University of Gujrat — attendance, billing, daily menu.',
    ['Mess-card verified meals', 'Unit-price monthly billing'],
    '',
    'https://github.com/fahadRiaz008',
  ),
  _Project(
    'MOBILE APP · 04',
    'ChatFlow Messenger',
    '',
    'Real-time 1-on-1 messaging with presence and delivery receipts.',
    ['Realtime 1-on-1 chat', 'Presence · Receipts'],
    '',
    'https://github.com/fahadRiaz008',
  ),
];

class _Projects extends StatefulWidget {
  const _Projects({required this.mobile});
  final bool mobile;
  @override
  State<_Projects> createState() => _ProjectsState();
}

class _ProjectsState extends State<_Projects> {
  late final PageController _pc;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _pc = PageController(viewportFraction: widget.mobile ? 0.72 : 0.42);
  }

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  void _move(int delta) {
    final next = (_index + delta).clamp(0, _projects.length - 1);
    _pc.animateToPage(
      next,
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const _SectionTitle('Projects · 3D Coverflow', 'Real world projects.'),
      SizedBox(
        height: 430,
        child: PageView.builder(
          controller: _pc,
          itemCount: _projects.length,
          onPageChanged: (i) => setState(() => _index = i),
          itemBuilder: (context, i) {
            return AnimatedBuilder(
              animation: _pc,
              builder: (context, child) {
                double offset = 0;
                if (_pc.hasClients && _pc.position.haveDimensions) {
                  offset = ((_pc.page ?? _index.toDouble()) - i).clamp(
                    -2.0,
                    2.0,
                  );
                } else {
                  offset = (_index - i).toDouble().clamp(-2.0, 2.0);
                }
                final a = offset.abs();
                final m = Matrix4.identity()
                  ..setEntry(3, 2, 0.0012)
                  ..rotateY(offset * 0.72)
                  ..scaleByDouble(1 - a * 0.1, 1 - a * 0.1, 1, 1);
                return Opacity(
                  opacity: (1 - a * 0.32).clamp(0.25, 1.0),
                  child: Transform(
                    transform: m,
                    alignment: Alignment.center,
                    child: child,
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: _ProjectCard(
                  project: _projects[i],
                  active: i == _index,
                  onTap: () => _pc.animateToPage(
                    i,
                    duration: const Duration(milliseconds: 550),
                    curve: Curves.easeInOutCubic,
                  ),
                ),
              ),
            );
          },
        ),
      ),
      const SizedBox(height: 8),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _flowButton('‹ Pichla', () => _move(-1)),
          const SizedBox(width: 10),
          _flowButton('Agla ›', () => _move(1)),
        ],
      ),
    ],
  );

  Widget _flowButton(String label, VoidCallback onTap) => OutlinedButton(
    onPressed: onTap,
    style: OutlinedButton.styleFrom(
      foregroundColor: const Color(0xFFFDE68A),
      side: BorderSide(color: _goldB.withValues(alpha: 0.6)),
      backgroundColor: _goldB.withValues(alpha: 0.08),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
    ),
    child: Text(label, style: _t(12, FontWeight.w900, const Color(0xFFFDE68A))),
  );
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({
    required this.project,
    required this.active,
    required this.onTap,
  });
  final _Project project;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: active ? null : onTap,
      child: Container(
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2B2110), Color(0xFF14100A)],
          ),
          border: Border.all(color: _goldB.withValues(alpha: 0.55)),
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
              color: Colors.black54,
              blurRadius: 36,
              offset: Offset(0, 22),
            ),
          ],
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
          decoration: BoxDecoration(
            color: const Color(0xFF0D0B07),
            borderRadius: BorderRadius.circular(21),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 52,
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      project.tag,
                      style: _t(9, FontWeight.w900, _goldB),
                    ),
                  ),
                  if (project.badge.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        project.badge,
                        style: _t(8, FontWeight.w900, const Color(0xFF111827)),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Text(project.name, style: _t(17, FontWeight.w900)),
              const SizedBox(height: 6),
              Text(
                project.desc,
                style: _t(11.5, FontWeight.w500, _muted).copyWith(height: 1.55),
              ),
              const SizedBox(height: 12),
              for (final tile in project.tiles) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    border: Border.all(color: _goldB.withValues(alpha: 0.32)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(tile, style: _t(10.5, FontWeight.w800)),
                ),
                const SizedBox(height: 8),
              ],
              const Spacer(),
              Row(
                children: [
                  if (project.liveUrl.isNotEmpty) ...[
                    Expanded(
                      child: _GoldButton(
                        'Live Demo ↗',
                        small: true,
                        onTap: () => UrlHelper.launchCustomUrl(project.liveUrl),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () =>
                          UrlHelper.launchCustomUrl(project.githubUrl),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _ink,
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.32),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                      child: Text('GitHub', style: _t(11, FontWeight.w800)),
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
}

class _Skills extends StatefulWidget {
  const _Skills();
  @override
  State<_Skills> createState() => _SkillsState();
}

class _SkillsState extends State<_Skills> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 9),
  )..repeat();
  static const _skills = [
    ('Flutter', 17.0),
    ('Dart', 14.0),
    ('Supabase', 16.0),
    ('Firebase', 15.0),
    ('GetX', 13.0),
    ('PostgreSQL', 13.0),
    ('REST APIs', 13.0),
    ('GitHub', 14.0),
    ('DSA · OOP', 13.0),
  ];

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const _SectionTitle('Skills · Floating', 'From schema to screen.'),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Wrap(
          spacing: 12,
          runSpacing: 16,
          children: [
            for (var i = 0; i < _skills.length; i++)
              _FloatingChip(
                label: _skills[i].$1,
                size: _skills[i].$2,
                animation: _c,
                phase: i / _skills.length,
              ),
          ],
        ),
      ),
    ],
  );
}

class _FloatingChip extends StatefulWidget {
  const _FloatingChip({
    required this.label,
    required this.size,
    required this.animation,
    required this.phase,
  });
  final String label;
  final double size;
  final Animation<double> animation;
  final double phase;
  @override
  State<_FloatingChip> createState() => _FloatingChipState();
}

class _FloatingChipState extends State<_FloatingChip> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    onEnter: (_) => setState(() => _hover = true),
    onExit: (_) => setState(() => _hover = false),
    child: AnimatedBuilder(
      animation: widget.animation,
      builder: (_, child) => Transform.translate(
        offset: Offset(
          0,
          math.sin((widget.animation.value + widget.phase) * math.pi * 2) * 6,
        ),
        child: child,
      ),
      child: AnimatedScale(
        scale: _hover ? 1.16 : 1,
        duration: const Duration(milliseconds: 220),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 11),
          decoration: BoxDecoration(
            color: const Color(0xFF14100A).withValues(alpha: 0.92),
            border: Border.all(color: _goldB.withValues(alpha: 0.55)),
            borderRadius: BorderRadius.circular(99),
            boxShadow: const [
              BoxShadow(
                color: Colors.black54,
                blurRadius: 22,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Text(
            widget.label,
            style: _t(widget.size, FontWeight.w900, const Color(0xFFFDE68A)),
          ),
        ),
      ),
    ),
  );
}

class _Experience extends StatelessWidget {
  const _Experience();
  static const _items = [
    (
      'JUL – SEP 2026',
      'Flutter Trainee · Creattorz',
      'Mobile app development training with certified program completion.',
    ),
    (
      '2026',
      'Flutter Intern · DevEx',
      'Industry experience building Flutter UI with Firebase integration.',
    ),
    (
      'TEACHING',
      'Home Tuition Teacher · Gujrat',
      'Three years of home tuition during the BS degree, plus teaching at Sokhal Tuition Center, Hafizabad.',
    ),
  ];

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const _SectionTitle('Experience', 'Professional journey.'),
      Stack(
        children: [
          Positioned(
            left: 5,
            top: 8,
            bottom: 8,
            child: Container(width: 2, color: _goldB.withValues(alpha: 0.4)),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < _items.length; i++) ...[
                  if (i > 0) const SizedBox(height: 20),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _items[i].$1,
                            style: _t(10.5, FontWeight.w900, _goldB),
                          ),
                          const SizedBox(height: 3),
                          Text(_items[i].$2, style: _t(15, FontWeight.w800)),
                          const SizedBox(height: 3),
                          Text(
                            _items[i].$3,
                            style: _t(
                              12,
                              FontWeight.w500,
                              _muted,
                            ).copyWith(height: 1.55),
                          ),
                        ],
                      ),
                      Positioned(
                        left: -26,
                        top: 4,
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _goldB,
                            boxShadow: [
                              BoxShadow(
                                color: _goldB.withValues(alpha: 0.7),
                                blurRadius: 12,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ],
  );
}

class _Resume extends StatelessWidget {
  const _Resume();
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const _SectionTitle('Resume', 'One page, everything.'),
      _Glass(
        padding: const EdgeInsets.all(18),
        child: Wrap(
          spacing: 16,
          runSpacing: 14,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Fahad_Riaz_Resume.pdf', style: _t(15, FontWeight.w800)),
                const SizedBox(height: 3),
                Text(
                  'Software Engineer & Mobile App Developer · Flutter · Supabase · Firebase',
                  style: _t(11.5, FontWeight.w500, _muted),
                ),
              ],
            ),
            _GoldButton('Download ↓', onTap: () => UrlHelper.downloadResume()),
          ],
        ),
      ),
    ],
  );
}

class _Contact extends StatelessWidget {
  const _Contact();
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 30),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          _goldA.withValues(alpha: 0.28),
          _goldB.withValues(alpha: 0.16),
        ],
      ),
      border: Border.all(color: _goldB.withValues(alpha: 0.45)),
      borderRadius: BorderRadius.circular(24),
    ),
    child: Column(
      children: [
        const _Eyebrow('Contact'),
        Text(
          "Let's build something\nworth shipping.",
          textAlign: TextAlign.center,
          style: _t(29, FontWeight.w900),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: [
            _GoldButton(
              'Email',
              onTap: () =>
                  UrlHelper.sendEmail(toEmail: 'riazfahad952@gmail.com'),
            ),
            _GhostButton(
              'LinkedIn',
              onTap: () => UrlHelper.launchCustomUrl(
                'https://linkedin.com/in/fahad-riaz008',
              ),
            ),
            _GhostButton(
              'GitHub',
              onTap: () =>
                  UrlHelper.launchCustomUrl('https://github.com/fahadRiaz008'),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          'riazfahad952@gmail.com',
          style: _t(11.5, FontWeight.w600, _muted),
        ),
      ],
    ),
  );
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.go});
  final void Function(String) go;
  @override
  Widget build(BuildContext context) {
    const items = [
      ('Home', 'home'),
      ('Education', 'education'),
      ('Projects', 'projects'),
      ('Resume', 'resume'),
      ('Hire', 'contact'),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF14100A).withValues(alpha: 0.96),
        border: Border.all(color: _goldB.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: InkWell(
                onTap: () => go(items[i].$2),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 6,
                  ),
                  child: Text(
                    items[i].$1,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _t(
                      10,
                      FontWeight.w900,
                      i == 0 ? _goldB : const Color(0xFFA89A7D),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
