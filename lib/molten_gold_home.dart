import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'core/utils/analytics.dart';
import 'core/utils/url_helper.dart';
import 'project_icons.dart';

const _bg = Color(0xFF0A0A08);
const _goldA = Color(0xFFD97706);
const _goldB = Color(0xFFFACC15);
const _ink = Color(0xFFF8F7F2);
const _muted = Color(0xFFC9BFA5);
const _goldGrad = LinearGradient(colors: [_goldA, _goldB]);

TextStyle _t(double size, FontWeight w, [Color c = _ink]) => TextStyle(
  fontFamily: 'Poppins',
  fontSize: size,
  fontWeight: w,
  color: c,
  height: 1.25,
);

Widget _goldText(String text, double size, FontWeight w) => ShaderMask(
  shaderCallback: (r) => _goldGrad.createShader(r),
  child: Text(
    text,
    textAlign: TextAlign.center,
    style: _t(size, w, Colors.white),
  ),
);

/// Fully diffuse radial light: eased multi-stop falloff so the glow has
/// no visible circular edge — it melts into the background.
RadialGradient _softRadial(Color color, double alpha) => RadialGradient(
  colors: [
    color.withValues(alpha: alpha),
    color.withValues(alpha: alpha * 0.55),
    color.withValues(alpha: alpha * 0.24),
    color.withValues(alpha: alpha * 0.08),
    color.withValues(alpha: 0),
  ],
  stops: const [0, 0.35, 0.62, 0.85, 1],
);

/// Fires [builder] with true once the widget scrolls into view.
class _VisibilityTrigger extends StatefulWidget {
  const _VisibilityTrigger({required this.builder});
  final Widget Function(bool visible) builder;
  @override
  State<_VisibilityTrigger> createState() => _VisibilityTriggerState();
}

class _VisibilityTriggerState extends State<_VisibilityTrigger> {
  bool _visible = false;
  ScrollPosition? _pos;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final pos = Scrollable.maybeOf(context)?.position;
    if (pos != _pos) {
      _pos?.removeListener(_check);
      _pos = pos;
      _pos?.addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_visible || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final vh = MediaQuery.sizeOf(context).height;
    if (top < vh * 0.92) {
      _pos?.removeListener(_check);
      setState(() => _visible = true);
    }
  }

  @override
  void dispose() {
    _pos?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(_visible);
}

/// Soft scroll glide (Manahil-style): when a section scrolls into view it
/// glides in from below — fade + rise + slight scale over ~950ms with a
/// soft ease-out, staggered by [delayMs]. Time-based (not scroll-scrubbed)
/// so the motion plays while the content is actually on screen; the old
/// scrubbed version finished below the fold and looked removed. Hero exempt.
class _Reveal extends StatefulWidget {
  const _Reveal({required this.child, this.delayMs = 0});
  final Widget child;
  final int delayMs;
  @override
  State<_Reveal> createState() => _RevealState();
}

class _RevealState extends State<_Reveal>
    with SingleTickerProviderStateMixin {
  ScrollPosition? _pos;
  bool _started = false;
  Timer? _delay;
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );
  late final Animation<double> _anim = CurvedAnimation(
    parent: _ctrl,
    curve: Curves.easeOutCubic,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final pos = Scrollable.maybeOf(context)?.position;
    if (pos != _pos) {
      _pos?.removeListener(_check);
      _pos = pos;
      _pos?.addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_started || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final vh = MediaQuery.sizeOf(context).height;
    // Start once the section top is inside the lower part of the screen,
    // so the whole glide is visible as you scroll down to it.
    if (top < vh * 0.94) {
      _started = true;
      _pos?.removeListener(_check);
      if (widget.delayMs > 0) {
        _delay = Timer(Duration(milliseconds: widget.delayMs), () {
          if (mounted) _ctrl.forward();
        });
      } else {
        _ctrl.forward();
      }
    }
  }

  @override
  void dispose() {
    _pos?.removeListener(_check);
    _delay?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      child: widget.child,
      builder: (_, child) {
        final t = _anim.value;
        if (t >= 1) return RepaintBoundary(child: child);
        return RepaintBoundary(
          child: Opacity(
            opacity: t,
            child: Transform.translate(
              offset: Offset(0, 80 * (1 - t)),
              child: Transform.scale(
                scale: 0.98 + 0.02 * t,
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Hover lift only (web) — no glow/light; harmless on touch.
class _HoverLift extends StatefulWidget {
  const _HoverLift({required this.child});
  final Widget child;
  @override
  State<_HoverLift> createState() => _HoverLiftState();
}

class _HoverLiftState extends State<_HoverLift> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    onEnter: (_) => setState(() => _hover = true),
    onExit: (_) => setState(() => _hover = false),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
      transform: Matrix4.translationValues(0, _hover ? -5 : 0, 0),
      child: widget.child,
    ),
  );
}

/// Vertical timeline line that draws itself ONCE when scrolled into
/// view, then stays settled. Own controller + started guard, so rebuilds
/// (scroll-spy etc.) can never restart the draw.
class _DrawLine extends StatefulWidget {
  const _DrawLine(this.id);
  final String id;
  @override
  State<_DrawLine> createState() => _DrawLineState();
}

class _DrawLineState extends State<_DrawLine>
    with SingleTickerProviderStateMixin {
  // Page-lifetime registry: even if this State is recreated by a
  // rebuild/resize/scroll-spy, a line that already drew stays drawn
  // and never animates a second time.
  static final Set<String> _drawn = {};
  ScrollPosition? _pos;
  bool _started = false;
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );
  late final Animation<double> _anim = CurvedAnimation(
    parent: _ctrl,
    curve: Curves.easeInOutCubic,
  );

  @override
  void initState() {
    super.initState();
    if (_drawn.contains(widget.id)) {
      _started = true;
      _ctrl.value = 1;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    final pos = Scrollable.maybeOf(context)?.position;
    if (pos != _pos) {
      _pos?.removeListener(_check);
      _pos = pos;
      _pos?.addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_started || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final vh = MediaQuery.sizeOf(context).height;
    if (top < vh * 0.92) {
      _started = true;
      _drawn.add(widget.id);
      _pos?.removeListener(_check);
      _ctrl.forward();
    }
  }

  @override
  void dispose() {
    _pos?.removeListener(_check);
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _anim,
    builder: (_, __) => LayoutBuilder(
      builder: (_, c) => Align(
        alignment: Alignment.topCenter,
        child: Container(
          key: ValueKey('draw-line-${widget.id}'),
          width: 2,
          height: c.maxHeight * _anim.value,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [_goldB, _goldA, _goldA.withValues(alpha: 0.35)],
            ),
            borderRadius: BorderRadius.circular(99),
          ),
        ),
      ),
    ),
  );
}


/// Horizontal gold line (section title underline / project card accent)
/// that draws itself exactly ONCE when scrolled into view and stays.
/// Page-lifetime registry: rebuilds, scroll-spy, resize or coverflow
/// swipes can never restart it, and it is never left static-dead.
/// Trigger is synced with the section glide (starts as the section top
/// enters, same duration/curve) so line + glide read as ONE motion,
/// not a glide followed by a second line animation.
class _DrawHLine extends StatefulWidget {
  const _DrawHLine(this.id, {this.width = 72});
  final String id;
  final double width;
  @override
  State<_DrawHLine> createState() => _DrawHLineState();
}

class _DrawHLineState extends State<_DrawHLine>
    with SingleTickerProviderStateMixin {
  static final Set<String> _drawn = {};
  ScrollPosition? _pos;
  bool _started = false;
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );
  late final Animation<double> _anim = CurvedAnimation(
    parent: _ctrl,
    curve: Curves.easeOutCubic,
  );

  @override
  void initState() {
    super.initState();
    if (_drawn.contains(widget.id)) {
      _started = true;
      _ctrl.value = 1;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    final pos = Scrollable.maybeOf(context)?.position;
    if (pos != _pos) {
      _pos?.removeListener(_check);
      _pos = pos;
      _pos?.addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_started || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final vh = MediaQuery.sizeOf(context).height;
    // Same moment the section glide starts (section top at 0.94vh,
    // this line sits ~70px below it), so both move together once.
    if (top < vh * 1.02) {
      _started = true;
      _drawn.add(widget.id);
      _pos?.removeListener(_check);
      _ctrl.forward();
    }
  }

  @override
  void dispose() {
    _pos?.removeListener(_check);
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _anim,
    builder: (_, __) => Container(
      key: ValueKey('draw-hline-${widget.id}'),
      width: widget.width * _anim.value,
      height: 3,
      decoration: BoxDecoration(
        gradient: _goldGrad,
        borderRadius: BorderRadius.circular(99),
      ),
    ),
  );
}

/// Counts up to [value] when scrolled into view.
class _CountUp extends StatelessWidget {
  const _CountUp(this.value);
  final double value;
  @override
  Widget build(BuildContext context) => _VisibilityTrigger(
    builder: (visible) => TweenAnimationBuilder<double>(
      tween: Tween(end: visible ? value : 0),
      duration: const Duration(milliseconds: 1500),
      curve: Curves.easeOutCubic,
      builder: (_, v, __) =>
          _goldText(v.toStringAsFixed(2), 20, FontWeight.w900),
    ),
  );
}

class MoltenGoldHome extends StatefulWidget {
  const MoltenGoldHome({super.key, this.initialProject});
  final String? initialProject;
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

  // Nav active section: set instantly on tap, then kept in sync by
  // scroll-spy as the user scrolls (mobile bottom bar + web pill nav).
  String _active = 'home';
  bool _programmaticScroll = false;
  static const _spyOrder = [
    'home',
    'about',
    'education',
    'projects',
    'skills',
    'experience',
    'resume',
    'contact',
  ];

  bool _precached = false;
  // Below-fold sections build one frame after the hero, so the first frame
  // (nav + hero ring/pic) is light and animates immediately instead of
  // competing with the whole page building at once on phones.
  bool _belowReady = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_precached) {
      _precached = true;
      // Decode the hero/contact photo immediately so the ring is never
      // empty when the splash fades (asset also preloaded in index.html).
      precacheImage(
        const ResizeImage(AssetImage('assets/images/profile.webp'), width: 400),
        context,
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_spy);
    if (widget.initialProject != null) {
      _belowReady = true; // deep link: projects must exist immediately
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _belowReady = true);
      });
    }
    if (widget.initialProject != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 350), () {
          if (mounted) _go('projects');
        });
      });
    }
  }

  void _go(String s) {
    // Light the tapped icon immediately; scroll-spy takes over again
    // once the animated scroll lands.
    if (_active != s) setState(() => _active = s);
    final ctx = _keys[s]?.currentContext;
    if (ctx != null) {
      _programmaticScroll = true;
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
        alignment: 0.13,
      ).whenComplete(() {
        // No spy run here: the tapped section stays lit even if the
        // next section is also on screen (e.g. Resume above Contact).
        // Scroll-spy resumes on the user's next manual scroll.
        _programmaticScroll = false;
      });
    }
  }

  /// Scroll-spy: the last section whose top has crossed 45% of the
  /// viewport is active; at the very bottom, Contact is active.
  void _spy() {
    if (_programmaticScroll || !mounted || !_scroll.hasClients) return;
    final vh = MediaQuery.sizeOf(context).height;
    var current = 'home';
    if (_scroll.position.pixels >=
        _scroll.position.maxScrollExtent - 4) {
      current = 'contact';
    } else {
      for (final s in _spyOrder) {
        final ctx = _keys[s]?.currentContext;
        final box = ctx?.findRenderObject() as RenderBox?;
        if (box == null || !box.hasSize) continue;
        if (box.localToGlobal(Offset.zero).dy <= vh * 0.45) current = s;
      }
    }
    if (current != _active) setState(() => _active = current);
  }

  @override
  void dispose() {
    _scroll.removeListener(_spy);
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final mobile = w < 760;
    final pad = mobile ? 16.0 : math.min(72.0, w * 0.07);
    Widget section(String key, Widget child, {bool reveal = true}) => Container(
      key: _keys[key],
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(pad, 34, pad, 10),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: reveal ? _Reveal(child: child) : child,
        ),
      ),
    );

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          Positioned.fill(child: _GoldGlows(scroll: _scroll)),
          SingleChildScrollView(
            controller: _scroll,
            child: Column(
              children: [
                const SizedBox(height: 118),
                section('home', _Hero(mobile: mobile, go: _go), reveal: false),
                const _Marquee(),
                // Stats are part of the first painted hero screen: build
                // them in frame one (no pop-in after splash), defer only
                // the sections below them.
                section('stats', _Stats(mobile: mobile), reveal: false),
                if (_belowReady) ...[
                  section('about', const _About()),
                  section('education', const _Education(), reveal: false),
                  section(
                    'projects',
                    _Projects(
                      mobile: mobile,
                      initialSlug: widget.initialProject,
                    ),
                  ),
                  section('skills', const _Skills()),
                  section('experience', const _Experience(), reveal: false),
                  section('resume', const _Resume()),
                  section('contact', const _Contact()),
                ],
                Padding(
                  padding: EdgeInsets.fromLTRB(pad, 18, pad, mobile ? 104 : 34),
                  child: Text(
                    'Fahad Riaz · Software Engineer & Mobile App Developer',
                    textAlign: TextAlign.center,
                    style: _t(11, FontWeight.w500, const Color(0xFF8A7C5C)),
                  ),
                ),
              ],
            ),
          ),
          // Scrolling content fades out under the floating nav instead
          // of a hard cut/overlap (Fahad's idea).
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 132,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      _bg.withValues(alpha: 0.96),
                      _bg.withValues(alpha: 0.72),
                      _bg.withValues(alpha: 0),
                    ],
                    stops: const [0, 0.62, 1],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _Nav(mobile: mobile, pad: pad, go: _go, active: _active),
          ),
          if (mobile)
            Positioned(
              left: 14,
              right: 14,
              bottom: 12 + MediaQuery.viewPaddingOf(context).bottom,
              child: _BottomNav(go: _go, active: _active),
            ),
        ],
      ),
    );
  }
}

class _GoldGlows extends StatefulWidget {
  const _GoldGlows({required this.scroll});
  final ScrollController scroll;
  @override
  State<_GoldGlows> createState() => _GoldGlowsState();
}

class _GoldGlowsState extends State<_GoldGlows>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 16),
  )..repeat(reverse: true);
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _blob(double size, Color color, double alpha) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: _softRadial(color, alpha),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 760;
    if (mobile) {
      // Static glows on phone: zero per-frame paint cost.
      return IgnorePointer(
        child: RepaintBoundary(
          child: Stack(
            children: [
              Positioned(
                top: -160,
                right: -120,
                child: _blob(680, _goldA, 0.11),
              ),
              Positioned(top: 640, left: -190, child: _blob(620, _goldB, 0.05)),
              Positioned(
                bottom: -220,
                right: -80,
                child: _blob(580, _goldA, 0.07),
              ),
            ],
          ),
        ),
      );
    }
    return IgnorePointer(
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: Listenable.merge([_c, widget.scroll]),
          builder: (_, __) {
            final mobile = MediaQuery.sizeOf(context).width < 760;
            final t = Curves.easeInOut.transform(_c.value);
            final sy = mobile
                ? 0.0
                : (widget.scroll.hasClients ? widget.scroll.offset : 0.0);
            return Stack(
              children: [
                Positioned(
                  top: -160 + t * 70 - sy * 0.12,
                  right: -120 - t * 60,
                  child: _blob(680, _goldA, mobile ? 0.11 : 0.20),
                ),
                Positioned(
                  top: 640 - t * 90 - sy * 0.06,
                  left: -190 + t * 70,
                  child: _blob(620, _goldB, mobile ? 0.05 : 0.09),
                ),
                Positioned(
                  bottom: -220 + t * 60 + sy * 0.04,
                  right: -80 - t * 50,
                  child: _blob(580, _goldA, mobile ? 0.07 : 0.12),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Slow gold marquee strip, like the reference portfolio's inner motion.
class _Marquee extends StatefulWidget {
  const _Marquee();
  @override
  State<_Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<_Marquee>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 26),
  )..repeat();
  static const _text =
      'FLUTTER  ✦  SUPABASE  ✦  FIREBASE  ✦  DART  ✦  GETX  ✦  POSTGRESQL  ✦  REST APIS  ✦  ';
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = _t(
      13,
      FontWeight.w900,
      _goldB.withValues(alpha: 0.75),
    ).copyWith(letterSpacing: 3);
    return Container(
      margin: const EdgeInsets.only(top: 26),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border.symmetric(
          horizontal: BorderSide(color: _goldB.withValues(alpha: 0.22)),
        ),
        color: _goldB.withValues(alpha: 0.03),
      ),
      child: SizedBox(
        height: 20,
        child: ClipRect(
          child: AnimatedBuilder(
            animation: _c,
            builder: (_, __) => Transform.translate(
              offset: Offset(-_c.value * 980, 0),
              child: OverflowBox(
                alignment: Alignment.centerLeft,
                maxWidth: double.infinity,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < 4; i++)
                      SizedBox(
                        width: 980,
                        child: Text(_text, style: style, softWrap: false),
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
        BoxShadow(
          color: Color(0x4D000000),
          blurRadius: 52,
          offset: Offset(0, 22),
        ),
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
      Text(title, style: _t(32, FontWeight.w800)),
      const SizedBox(height: 10),
      _DrawHLine('title-$eyebrow'),
      const SizedBox(height: 18),
    ],
  );
}

class _Nav extends StatelessWidget {
  const _Nav({
    required this.mobile,
    required this.pad,
    required this.go,
    required this.active,
  });
  final bool mobile;
  final double pad;
  final void Function(String) go;
  final String active;
  @override
  Widget build(BuildContext context) {
    const links = [
      ('About', 'about', Icons.person_outline),
      ('Education', 'education', Icons.school_outlined),
      ('Skills', 'skills', Icons.bolt_outlined),
      ('Projects', 'projects', Icons.rocket_launch_outlined),
      ('Experience', 'experience', Icons.timeline_outlined),
      ('Resume', 'resume', Icons.description_outlined),
    ];
    return Padding(
      padding: EdgeInsets.fromLTRB(pad, 18, pad, 4),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(
                sigmaX: mobile ? 10 : 16,
                sigmaY: mobile ? 10 : 16,
              ),
              child: Container(
                padding: const EdgeInsets.fromLTRB(18, 10, 10, 10),
                decoration: BoxDecoration(
                  color: const Color(0xB814100A),
                  border:
                      Border.all(color: Colors.white.withValues(alpha: 0.16)),
                  borderRadius: BorderRadius.circular(99),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x66000000),
                      blurRadius: 28,
                      offset: Offset(0, 10),
                    ),
                  ],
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
                    Tooltip(
                      message: l.$1,
                      child: IconButton(
                        onPressed: () => go(l.$2),
                        icon: Icon(l.$3, size: 22),
                        color: active == l.$2
                            ? _goldB
                            : const Color(0xFFCFD2DC),
                        style: IconButton.styleFrom(
                          backgroundColor: active == l.$2
                              ? _goldB.withValues(alpha: 0.16)
                              : Colors.transparent,
                        ),
                        hoverColor: _goldB.withValues(alpha: 0.14),
                        splashColor: _goldB.withValues(alpha: 0.2),
                        tooltip: l.$1,
                        padding: const EdgeInsets.all(11),
                        constraints: const BoxConstraints(
                          minWidth: 44,
                          minHeight: 44,
                        ),
                        visualDensity: VisualDensity.standard,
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
      boxShadow: const [
        BoxShadow(
          color: Color(0x59000000),
          blurRadius: 36,
          offset: Offset(0, 14),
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
            horizontal: small ? 10 : 20,
            vertical: small ? 9 : 13,
          ),
          child: Center(
            widthFactor: 1,
            child: Text(
              label,
              maxLines: 1,
              softWrap: false,
              style: _t(
                small ? 12 : 13,
                FontWeight.w900,
                const Color(0xFF14100A),
              ),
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
            decoration: BoxDecoration(shape: BoxShape.circle, color: _goldB),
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
  );
  @override
  void initState() {
    super.initState();
    // Photo/ring painted in first frame; splash hides after it, so no
    // delayed fade-in pop after the splash.
    _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _chip(String label, double delay, bool mobile) => AnimatedBuilder(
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
        boxShadow: mobile
            ? null
            : const [
                BoxShadow(
                  color: Color(0x4D000000),
                  blurRadius: 36,
                  offset: Offset(0, 14),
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
        AnimatedOpacity(
          opacity: 1,
          duration: Duration.zero,
          child: SizedBox(
            width: size + 96,
            height: size + 44,
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                // Static halo: painted once, isolated.
                RepaintBoundary(
                  child: Container(
                    width: size + 120,
                    height: size + 120,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Color(0x24FACC15),
                          Color(0x0FFACC15),
                          Color(0x00FACC15),
                        ],
                        stops: [0, 0.55, 1],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: size,
                  height: size,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Static profile image: never repainted by ring motion.
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: RepaintBoundary(
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: _bg, width: 3),
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/images/profile.webp',
                                  cacheWidth: 400,
                                  filterQuality: FilterQuality.medium,
                                  gaplessPlayback: true,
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
                      ),
                      // Animated gold ring: CustomPainter stroke only,
                      // isolated repaint, no blur/shadow/opacity layers.
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.all(13),
                          child: RepaintBoundary(
                            child: AnimatedBuilder(
                              animation: _c,
                              builder: (_, child) => Transform.rotate(
                                angle: _c.value * math.pi * 2,
                                child: child,
                              ),
                              child: const CustomPaint(
                                painter: _GoldRingPainter(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Dashed outer ring, counter-rotating, isolated.
                      Positioned.fill(
                        child: RepaintBoundary(
                          child: AnimatedBuilder(
                            animation: _c,
                            builder: (_, child) => Transform.rotate(
                              angle: -_c.value * math.pi * 2,
                              child: child,
                            ),
                            child: CustomPaint(painter: _DashedRingPainter()),
                          ),
                        ),
                      ),
                      Positioned(
                        left: -34,
                        top: 24,
                        child: _chip('Flutter', 0, mobile),
                      ),
                      Positioned(
                        right: -40,
                        top: 62,
                        child: _chip('Supabase', 0.33, mobile),
                      ),
                      Positioned(
                        left: -30,
                        bottom: 34,
                        child: _chip('Firebase', 0.66, mobile),
                      ),
                      Positioned(
                        right: -8,
                        bottom: 12,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: _goldGrad,
                            borderRadius: BorderRadius.circular(99),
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
              ],
            ),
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

class _GoldRingPainter extends CustomPainter {
  const _GoldRingPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..shader = const SweepGradient(
        colors: [_goldB, _goldA, Color(0xFFFFF7CC), Color(0xFFB45309), _goldB],
      ).createShader(rect);
    canvas.drawCircle(size.center(Offset.zero), size.width / 2 - 4, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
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
  final _pageCtrl = PageController(viewportFraction: 0.72);
  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }
  static const _items = [
    ('Live', 'Systems deployed on web & Android'),
    ('3.38', 'BS Software Engineering CGPA'),
    ('Govt.', 'Certified Flutter Developer · PSDI'),
    ('A+', 'Final Year Project · MessMaster'),
  ];

  Widget _card((String, String) it) => _HoverLift(
    child: _Glass(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (it.$1 == '3.38')
            const _CountUp(3.38)
          else
            _goldText(it.$1, 20, FontWeight.w900),
          const SizedBox(height: 4),
          Text(it.$2, style: _t(11, FontWeight.w500, _muted)),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    if (!widget.mobile) {
      return Row(
        children: [
          for (var i = 0; i < _items.length; i++) ...[
            if (i > 0) const SizedBox(width: 12),
            Expanded(
              child: SizedBox(height: 104, child: _card(_items[i])),
            ),
          ],
        ],
      );
    }
    return Column(
      children: [
        SizedBox(
          height: 104,
          child: PageView.builder(
            controller: _pageCtrl,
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
      _HoverLift(
        child: _Glass(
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
          const Positioned(left: 5, top: 10, bottom: 10, child: _DrawLine('education')),
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: Column(
              children: [
                for (var i = 0; i < _items.length; i++) ...[
                  if (i > 0) const SizedBox(height: 14),
                  _HoverLift(child: _eduCard(_items[i])),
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
    this.problem,
    this.solution,
    this.result,
    this.liveUrl,
    this.githubUrl,
    this.iconBytes,
  );
  final String tag;
  final String name;
  final String badge;
  final String desc;

  /// Mini case study shown inside the card.
  final String problem;
  final String solution;
  final String result;
  final String liveUrl;
  final String githubUrl;
  final List<int> iconBytes;
}

final _projects = [
  _Project(
    'FULL-STACK · 01',
    'Phintech — School LMS',
    'LIVE',
    'Admin, Teacher & Student dashboards, fees PDF bills, reports and notifications.',
    'School fees, attendance and results ran on paper and spreadsheets.',
    'One LMS with Admin, Teacher & Student panels — PDF fee bills, attendance, results, reports.',
    'Live on web & Android, real school data in Supabase with RLS.',
    'https://phintech-school-lms.web.app',
    'https://github.com/fahadRiaz008/phintech',
    phintechIconBytes,
  ),
  _Project(
    'FLUTTER WEB · 02',
    'Inventory Management',
    'LIVE',
    'Stock, purchase orders and sales orders with animated UI.',
    'Stock and orders were hard to track across purchase and sales.',
    'Order pipelines — purchase to received, sales to delivered — stock updates itself.',
    'Live Flutter web system with animated Aurora Glass UI.',
    'https://fahad-inventory.web.app',
    'https://github.com/fahadRiaz008/inventory-management-system',
    inventoryIconBytes,
  ),
  _Project(
    'FINAL YEAR PROJECT · 03',
    'MessMaster',
    'FYP · A+',
    'Hostel mess system for University of Gujrat — attendance, billing, daily menu.',
    'Hostel mess billing and meal attendance were manual and disputed.',
    'Mess-card verified meals, unit-price monthly billing, daily menu, expenses.',
    'Digitised the university hostel mess — Final Year Project graded A+.',
    'https://mess-managemnt-7b196.web.app',
    'https://github.com/alizainanwar/mess_management_system',
    messmasterIconBytes,
  ),
  _Project(
    'MOBILE APP · 04',
    'ChatFlow Messenger',
    'LIVE',
    'Real-time 1-on-1 messaging with presence and delivery receipts.',
    'Chat apps feel broken without live presence and delivery state.',
    'Real-time 1-on-1 messaging with online presence and read receipts.',
    'Smooth Flutter messenger backed by realtime database.',
    'https://chatflow-cbcb1.web.app',
    'https://github.com/fahadRiaz008/chatflow',
    chatflowIconBytes,
  ),
  _Project(
    'AI AUTOMATION · 05',
    'AI Chatbot for Business',
    'LIVE',
    'Customisable AI chatbot studio — each business sets its own bot, answers and leads.',
    'Businesses lose customers when replies are slow outside working hours.',
    'Chatbot studio where owners write their bot name, greeting, colour and answers — live chat preview, analytics and teach-the-bot.',
    'Live product businesses can customise and embed; built for international AI-automation demand.',
    'https://fahad-ai-chatbot.web.app',
    'https://github.com/fahadRiaz008/ai-chatbot',
    chatbotIconBytes,
  ),
];

class _Projects extends StatefulWidget {
  const _Projects({required this.mobile, this.initialSlug});
  final bool mobile;
  final String? initialSlug;
  @override
  State<_Projects> createState() => _ProjectsState();
}

class _ProjectsState extends State<_Projects> {
  late final PageController _pc;
  int _index = 0;
  static const _slugs = ['phintech','inventory','messmaster','chatflow','ai-chatbot'];

  @override
  void initState() {
    super.initState();
    final i = _slugs.indexOf(widget.initialSlug ?? '');
    _index = i < 0 ? 0 : i;
    _pc = PageController(
      viewportFraction: widget.mobile ? 0.74 : 0.38,
      initialPage: _index,
    );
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
        height: widget.mobile ? 600 : 582,
        child: PageView.builder(
          // Corners/shadows of tilted side cards must never be cut by
          // the viewport bounds.
          clipBehavior: Clip.none,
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
                  ..rotateY(offset * 0.62)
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
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 22),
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
          _flowButton('‹ Previous', () => _move(-1)),
          const SizedBox(width: 16),
          for (var i = 0; i < _projects.length; i++)
            GestureDetector(
              onTap: () => _pc.animateToPage(
                i,
                duration: const Duration(milliseconds: 550),
                curve: Curves.easeInOutCubic,
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: i == _index ? 22 : 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  gradient: i == _index ? _goldGrad : null,
                  color: i == _index ? null : _goldB.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
          const SizedBox(width: 16),
          _flowButton('Next ›', () => _move(1)),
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

  Widget _caseLine(String label, String text) => Padding(
    padding: const EdgeInsets.only(bottom: 7),
    child: RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$label  ',
            style: _t(9, FontWeight.w900, _goldB).copyWith(letterSpacing: 1.1),
          ),
          TextSpan(
            text: text,
            style: _t(10.5, FontWeight.w500, _muted).copyWith(height: 1.45),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: active ? null : onTap,
      child: Container(
        key: ValueKey('project-card-${project.name}'),
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2B2110), Color(0xFF14100A)],
          ),
          border: Border.all(
            color: _goldB.withValues(alpha: active ? 0.85 : 0.45),
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
              color: Color(0x59000000),
              blurRadius: 64,
              offset: Offset(0, 28),
            ),
          ],
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(15, 12, 15, 14),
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
              const SizedBox(height: 12),
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: _goldB.withValues(alpha: 0.5)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(
                    Uint8List.fromList(project.iconBytes),
                    fit: BoxFit.cover,
                    cacheWidth: 92,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(project.name, style: _t(18, FontWeight.w900)),
              const SizedBox(height: 6),
              _DrawHLine('project-${project.name}', width: 44),
              const SizedBox(height: 10),
              Text(
                project.desc,
                style: _t(11.5, FontWeight.w500, _muted).copyWith(height: 1.5),
              ),
              const SizedBox(height: 13),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(12, 11, 12, 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.045),
                  border: Border.all(color: _goldB.withValues(alpha: 0.28)),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CASE STUDY',
                      style: _t(
                        8.5,
                        FontWeight.w900,
                        const Color(0xFFFDE68A),
                      ).copyWith(letterSpacing: 2),
                    ),
                    const SizedBox(height: 8),
                    _caseLine('PROBLEM', project.problem),
                    _caseLine('SOLUTION', project.solution),
                    _caseLine('RESULT', project.result),
                  ],
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  if (project.liveUrl.isNotEmpty) ...[
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: _GoldButton(
                          // Short label on phones so the text is never clipped.
                          MediaQuery.sizeOf(context).width < 760
                              ? 'Demo ↗'
                              : 'Live Demo ↗',
                          small: true,
                          onTap: () {
                            Analytics.projectDemoClick(project.name);
                            UrlHelper.launchCustomUrl(project.liveUrl);
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: OutlinedButton(
                        onPressed: () =>
                            UrlHelper.launchCustomUrl(project.githubUrl),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _ink,
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: 0.32),
                          ),
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(99),
                          ),
                        ),
                        child: Text('GitHub', style: _t(11, FontWeight.w800)),
                      ),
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

  // label, font size, x fraction, y fraction — scattered like the mockup,
  // deliberately not a uniform grid.
  static const _skills = [
    ('Flutter', 20.0, 0.02, 0.04),
    ('AI Automation', 17.0, 0.28, 0.02),
    ('Supabase', 18.0, 0.56, 0.06),
    ('Firebase', 17.0, 0.82, 0.02),
    ('Dart', 15.0, 0.05, 0.38),
    ('AI Chatbots', 16.0, 0.27, 0.36),
    ('GetX', 13.0, 0.55, 0.40),
    ('PostgreSQL', 14.0, 0.77, 0.36),
    ('REST APIs', 13.0, 0.03, 0.74),
    ('LLM Integration', 14.0, 0.25, 0.72),
    ('GitHub', 15.0, 0.57, 0.76),
    ('DSA · OOP', 13.0, 0.79, 0.72),
  ];

  // Liquid physics state: every chip has a position and velocity.
  // Springs pull chips home, the pointer attracts the nearest chip and
  // pushes the rest aside, and separation keeps them from overlapping.
  final _pos = <Offset>[];
  final _vel = <Offset>[];
  Size _area = Size.zero;
  Offset? _pointerLocal;
  Offset _pointerVel = Offset.zero;
  DateTime _pointerSeen = DateTime.fromMillisecondsSinceEpoch(0);
  double _lastStep = -1;
  bool _mobile = false;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  // Phone layout: hand-placed for ~360px width so chips breathe instead
  // of clamping/overlapping the wide web scatter.
  static const _mobileHomes = [
    (0.02, 0.01), // Flutter
    (0.02, 0.18), // AI Automation
    (0.02, 0.35), // Supabase
    (0.54, 0.35), // Firebase
    (0.56, 0.01), // Dart
    (0.50, 0.52), // AI Chatbots
    (0.58, 0.18), // GetX
    (0.52, 0.69), // PostgreSQL
    (0.02, 0.69), // REST APIs
    (0.46, 0.86), // LLM Integration
    (0.02, 0.86), // GitHub
    (0.02, 0.52), // DSA · OOP
  ];

  double _font(int i, bool mobile) =>
      mobile ? math.max(12.5, _skills[i].$2 - 2.5) : _skills[i].$2;

  Size _chipSize(int i, [bool mobile = false]) {
    final label = _skills[i].$1;
    final font = _font(i, mobile);
    return Size(label.length * font * 0.66 + (mobile ? 34 : 40), font + 26);
  }

  Offset _home(int i, double w, double h, bool mobile) {
    final size = _chipSize(i, mobile);
    final a = (_c.value + i / _skills.length) * math.pi * 2;
    // Lively bob on phone too — same energy as web, slightly wider sway.
    final bob = Offset(
      math.cos(a) * (mobile ? 5 : 3),
      math.sin(a) * (5.0 + (i % 3) * 2.5),
    );
    final fx = mobile ? _mobileHomes[i].$1 : _skills[i].$3;
    final fy = mobile ? _mobileHomes[i].$2 : _skills[i].$4;
    final x = (fx * w).clamp(0.0, math.max(0.0, w - size.width));
    final y = fy * (h - 56);
    return Offset(x.toDouble(), y) + bob;
  }

  void _onPointer(Offset local, Size area) {
    final now = DateTime.now();
    final prev = _pointerLocal;
    if (prev != null) {
      // Pointer velocity (px/s, smoothed) — flings nearby chips along.
      final raw = (local - prev) * 18;
      _pointerVel = Offset.lerp(_pointerVel, raw, 0.45) ?? raw;
    }
    _pointerLocal = local;
    _pointerSeen = now;
    if (_pos.length != _skills.length) return;
    // Impulse: nearest chip follows the finger, neighbours slide aside.
    var nearest = 0;
    var best = double.infinity;
    for (var i = 0; i < _pos.length; i++) {
      final center =
          _pos[i] +
          Offset(
            _chipSize(i, _mobile).width / 2,
            _chipSize(i, _mobile).height / 2,
          );
      final d = (center - local).distance;
      if (d < best) {
        best = d;
        nearest = i;
      }
    }
    for (var i = 0; i < _pos.length; i++) {
      final size = _chipSize(i, _mobile);
      final center = _pos[i] + Offset(size.width / 2, size.height / 2);
      final delta = center - local;
      final d = math.max(24.0, delta.distance);
      final falloff = (1 - (d / (_mobile ? 260 : 340))).clamp(0.0, 1.0);
      if (i == nearest) {
        _vel[i] += _pointerVel * (_mobile ? 0.085 : 0.055);
      } else {
        // Slide away from the finger, like liquid parting around it.
        _vel[i] +=
            (delta / d) * falloff * (_mobile ? 42 : 26) +
            _pointerVel * falloff * (_mobile ? 0.035 : 0.02);
      }
    }
  }

  List<Offset> _positions(double w, double h, {bool mobile = false}) {
    if (_pos.length != _skills.length || _area != Size(w, h)) {
      final first = _pos.length != _skills.length;
      _area = Size(w, h);
      if (first) {
        _pos
          ..clear()
          ..addAll([
            for (var i = 0; i < _skills.length; i++) _home(i, w, h, mobile),
          ]);
        _vel
          ..clear()
          ..addAll(List.filled(_skills.length, Offset.zero));
      }
    }
    // One physics step per animation frame.
    if (_lastStep == _c.value) return _pos;
    _lastStep = _c.value;
    const dt = 1 / 60;
    final pointerActive =
        _pointerLocal != null &&
        DateTime.now().difference(_pointerSeen).inMilliseconds < 900;

    var nearest = -1;
    if (pointerActive) {
      var best = double.infinity;
      for (var i = 0; i < _pos.length; i++) {
        final size = _chipSize(i, mobile);
        final center = _pos[i] + Offset(size.width / 2, size.height / 2);
        final d = (center - _pointerLocal!).distance;
        if (d < best) {
          best = d;
          nearest = i;
        }
      }
    }

    for (var i = 0; i < _pos.length; i++) {
      final size = _chipSize(i, mobile);
      final home = _home(i, w, h, mobile);
      // Spring home (gentle, liquid settle-back).
      var accel = (home - _pos[i]) * (mobile ? 11 : 14);
      if (pointerActive) {
        final center = _pos[i] + Offset(size.width / 2, size.height / 2);
        final delta = center - _pointerLocal!;
        final d = math.max(24.0, delta.distance);
        if (i == nearest) {
          // Nearest chip is drawn toward the finger/cursor.
          final target =
              _pointerLocal! - Offset(size.width / 2, size.height / 2);
          accel += (target - _pos[i]) * (mobile ? 34 : 22);
        } else {
          // Others part aside, stronger when closer.
          final falloff = (1 - (d / (mobile ? 240 : 320))).clamp(0.0, 1.0);
          accel += (delta / d) * falloff * falloff * (mobile ? 2400 : 1500);
        }
      }
      _vel[i] = (_vel[i] + accel * dt) * (mobile ? 0.92 : 0.90);
      _pos[i] += _vel[i] * dt;
      // Clamp inside area with a soft bounce.
      final maxX = math.max(0.0, w - size.width);
      final maxY = math.max(0.0, h - size.height);
      var x = _pos[i].dx;
      var y = _pos[i].dy;
      if (x < 0 || x > maxX) _vel[i] = Offset(-_vel[i].dx * 0.35, _vel[i].dy);
      if (y < 0 || y > maxY) _vel[i] = Offset(_vel[i].dx, -_vel[i].dy * 0.35);
      _pos[i] = Offset(x.clamp(0.0, maxX), y.clamp(0.0, maxY));
    }

    // Separation: chips can never overlap (position + velocity aware).
    const gap = 10.0;
    for (var pass = 0; pass < 24; pass++) {
      var moved = false;
      for (var i = 0; i < _pos.length; i++) {
        for (var j = i + 1; j < _pos.length; j++) {
          final si = _chipSize(i, mobile);
          final sj = _chipSize(j, mobile);
          final ri = Rect.fromLTWH(_pos[i].dx, _pos[i].dy, si.width, si.height);
          final rj = Rect.fromLTWH(_pos[j].dx, _pos[j].dy, sj.width, sj.height);
          final overlapX =
              (ri.width + rj.width) / 2 +
              gap -
              (ri.center.dx - rj.center.dx).abs();
          final overlapY =
              (ri.height + rj.height) / 2 +
              gap -
              (ri.center.dy - rj.center.dy).abs();
          if (overlapX > 0 && overlapY > 0) {
            moved = true;
            if (overlapX < overlapY) {
              final dir = ri.center.dx <= rj.center.dx ? 1.0 : -1.0;
              _pos[i] = _pos[i].translate(-dir * overlapX / 2, 0);
              _pos[j] = _pos[j].translate(dir * overlapX / 2, 0);
              _vel[i] = Offset(_vel[i].dx - dir * 18, _vel[i].dy);
              _vel[j] = Offset(_vel[j].dx + dir * 18, _vel[j].dy);
            } else {
              final dir = ri.center.dy <= rj.center.dy ? 1.0 : -1.0;
              _pos[i] = _pos[i].translate(0, -dir * overlapY / 2);
              _pos[j] = _pos[j].translate(0, dir * overlapY / 2);
              _vel[i] = Offset(_vel[i].dx, _vel[i].dy - dir * 18);
              _vel[j] = Offset(_vel[j].dx, _vel[j].dy + dir * 18);
            }
          }
        }
      }
      for (var i = 0; i < _pos.length; i++) {
        final size = _chipSize(i, mobile);
        _pos[i] = Offset(
          _pos[i].dx.clamp(0.0, math.max(0.0, w - size.width)),
          _pos[i].dy.clamp(0.0, math.max(0.0, h - size.height)),
        );
      }
      if (!moved) break;
    }
    return _pos;
  }

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 760;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('Skills · Floating', 'From schema to screen — now with AI.'),
        LayoutBuilder(
          builder: (_, c) {
            final w = c.maxWidth;
            _mobile = mobile;
            final h = mobile ? 520.0 : 380.0;
            final area = Size(w, h);
            // Horizontal drags belong to the liquid skills; vertical
            // drags still scroll the page.
            return GestureDetector(
              behavior: HitTestBehavior.translucent,
              onHorizontalDragUpdate: (e) => _onPointer(e.localPosition, area),
              child: Listener(
                behavior: HitTestBehavior.translucent,
                onPointerHover: (e) => _onPointer(e.localPosition, area),
                onPointerDown: (e) => _onPointer(e.localPosition, area),
                onPointerMove: (e) => _onPointer(e.localPosition, area),
                onPointerUp: (_) => _pointerVel = Offset.zero,
                onPointerCancel: (_) => _pointerVel = Offset.zero,
                child: SizedBox(
                  height: h,
                  child: AnimatedBuilder(
                    animation: _c,
                    builder: (_, __) {
                      final pos = _positions(w, h, mobile: mobile);
                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned(
                            left: w * 0.30,
                            top: h * 0.08,
                            child: Container(
                              width: h * 0.84,
                              height: h * 0.84,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: _goldB.withValues(alpha: 0.14),
                                ),
                              ),
                            ),
                          ),
                          for (final d in const [
                            (0.3, 0.2),
                            (0.66, 0.55),
                            (0.12, 0.55),
                            (0.9, 0.3),
                          ])
                            Positioned(
                              left: w * d.$1,
                              top: h * d.$2,
                              child: Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _goldB.withValues(alpha: 0.55),
                                ),
                              ),
                            ),
                          for (var i = 0; i < _skills.length; i++)
                            Positioned(
                              left: pos[i].dx,
                              top: pos[i].dy,
                              child: _Reveal(
                                delayMs: i * 90,
                                child: _FloatingChip(
                                  label: _skills[i].$1,
                                  size: _font(i, mobile),
                                  rotation:
                                      math.sin(
                                        (_c.value + i / _skills.length) *
                                            math.pi *
                                            2,
                                      ) *
                                      0.03,
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _FloatingChip extends StatefulWidget {
  const _FloatingChip({
    required this.label,
    required this.size,
    required this.rotation,
  });
  final String label;
  final double size;
  final double rotation;
  @override
  State<_FloatingChip> createState() => _FloatingChipState();
}

class _FloatingChipState extends State<_FloatingChip> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    onEnter: (_) => setState(() => _hover = true),
    onExit: (_) => setState(() => _hover = false),
    child: GestureDetector(
      onTap: () => setState(() => _hover = !_hover),
      child: Transform.rotate(
        angle: widget.rotation,
        child: AnimatedScale(
          scale: _hover ? 1.18 : 1,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutBack,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF14100A).withValues(alpha: 0.94),
              border: Border.all(color: _goldB.withValues(alpha: 0.55)),
              borderRadius: BorderRadius.circular(99),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x4D000000),
                  blurRadius: 40,
                  offset: Offset(0, 16),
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
      const _SectionTitle('Experience', 'Professional journey.',),
      Stack(
        children: [
          const Positioned(left: 5, top: 8, bottom: 8, child: _DrawLine('experience')),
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
      _HoverLift(
        child: _Glass(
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
              _GoldButton(
                'Download ↓',
                onTap: () => UrlHelper.downloadResume(),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

class _Contact extends StatefulWidget {
  const _Contact();
  @override
  State<_Contact> createState() => _ContactState();
}

class _ContactState extends State<_Contact>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  )..repeat(reverse: true);
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _pill(IconData icon, String label, VoidCallback onTap) => _HoverLift(
    child: OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16, color: _goldB),
      label: Text(label, style: _t(12.5, FontWeight.w800)),
      style: OutlinedButton.styleFrom(
        foregroundColor: _ink,
        side: BorderSide(color: _goldB.withValues(alpha: 0.5)),
        backgroundColor: Colors.white.withValues(alpha: 0.05),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 760;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(1.6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _goldB.withValues(alpha: 0.85),
            _goldA.withValues(alpha: 0.35),
            _goldB.withValues(alpha: 0.65),
          ],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(
            color: Color(0x66000000),
            blurRadius: 64,
            offset: Offset(0, 28),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28.5),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1C1509), Color(0xFF0D0B07)],
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // drifting gold glow inside the panel
              AnimatedBuilder(
                animation: _c,
                builder: (_, __) {
                  final t = Curves.easeInOut.transform(_c.value);
                  return Positioned(
                    top: -140 + t * 50,
                    right: -90 - t * 70,
                    child: Container(
                      width: 480,
                      height: 480,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: _softRadial(_goldB, 0.16),
                      ),
                    ),
                  );
                },
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: mobile ? 20 : 40,
                  vertical: mobile ? 34 : 44,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // photo in gold ring + open to work
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 84,
                                height: 84,
                                padding: const EdgeInsets.all(3),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: SweepGradient(
                                    colors: [
                                      _goldB,
                                      _goldA,
                                      Color(0xFFFFF7CC),
                                      _goldB,
                                    ],
                                  ),
                                ),
                                child: ClipOval(
                                  child: Image.asset(
                                    'assets/images/profile.webp',
                                    cacheWidth: 260,
                                    fit: BoxFit.cover,
                                    alignment: Alignment.topCenter,
                                    errorBuilder: (_, __, ___) => Container(
                                      color: const Color(0xFF2B2110),
                                      alignment: Alignment.center,
                                      child: const Icon(
                                        Icons.person,
                                        color: _goldB,
                                        size: 36,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                right: -2,
                                bottom: 2,
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _goldB,
                                    border: Border.all(color: _bg, width: 2.5),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const _OpenToWorkPill(),
                          const SizedBox(height: 18),
                          Text(
                            'Have an idea?',
                            textAlign: TextAlign.center,
                            style: _t(mobile ? 30 : 40, FontWeight.w900),
                          ),
                          _goldText(
                            "Let's ship it together.",
                            mobile ? 30 : 40,
                            FontWeight.w900,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'A Flutter app, a full management system, or a role on your team — one message is enough to start.',
                            textAlign: TextAlign.center,
                            style: _t(
                              13,
                              FontWeight.w500,
                              _muted,
                            ).copyWith(height: 1.65),
                          ),
                          const SizedBox(height: 24),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              _GoldButton(
                                '✉  Email me',
                                onTap: () {
                                  Analytics.contactClick('email');
                                  UrlHelper.sendEmail(
                                    toEmail: 'riazfahad952@gmail.com',
                                  );
                                },
                              ),
                              _pill(Icons.work_outline, 'LinkedIn', () {
                                Analytics.contactClick('linkedin');
                                UrlHelper.launchCustomUrl(
                                  'https://linkedin.com/in/fahad-riaz008',
                                );
                              }),
                              _pill(Icons.code, 'GitHub', () {
                                Analytics.contactClick('github');
                                UrlHelper.launchCustomUrl(
                                  'https://github.com/fahadRiaz008',
                                );
                              }),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'riazfahad952@gmail.com',
                            textAlign: TextAlign.center,
                            style: _t(
                              11.5,
                              FontWeight.w700,
                              const Color(0xFFFDE68A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.go, required this.active});
  final void Function(String) go;
  final String active;
  @override
  Widget build(BuildContext context) {
    const items = [
      ('Home', 'home', Icons.home_outlined),
      ('Education', 'education', Icons.school_outlined),
      ('Projects', 'projects', Icons.rocket_launch_outlined),
      ('Resume', 'resume', Icons.description_outlined),
      ('Hire', 'contact', Icons.handshake_outlined),
    ];
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF14100A),
        border: Border.all(color: _goldB.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: InkWell(
                onTap: () => go(items[i].$2),
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: 64,
                  child: Center(
                    child: Icon(
                      items[i].$3,
                      size: 24,
                      semanticLabel: items[i].$1,
                      color: active == items[i].$2
                          ? _goldB
                          : const Color(0xFFA89A7D),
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
