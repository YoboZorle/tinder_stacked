import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.black,
    ),
  );
  runApp(const AiOsAnalyticsApp());
}

class AiOsAnalyticsApp extends StatelessWidget {
  const AiOsAnalyticsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ai OS Analytics',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const AnalyticsDeckScreen(),
    );
  }
}

enum CardKind { wind, weather, airQuality, uvIndex }

class AnalyticsCardData {
  final String id;
  final CardKind kind;
  final String titleTop;
  final String titleBottom;
  final String value;
  final String unitOrSub;
  final String location;
  final Color peekColorStart;
  final Color peekColorEnd;

  const AnalyticsCardData({
    required this.id,
    required this.kind,
    required this.titleTop,
    required this.titleBottom,
    required this.value,
    required this.unitOrSub,
    required this.location,
    required this.peekColorStart,
    required this.peekColorEnd,
  });
}

const List<AnalyticsCardData> _initialCards = [
  AnalyticsCardData(
    id: 'wind_01',
    kind: CardKind.wind,
    titleTop: 'Wind',
    titleBottom: 'Speed',
    value: '07',
    unitOrSub: 'MPH',
    location: 'New York',
    peekColorStart: Color(0xFF8FB0FF),
    peekColorEnd: Color(0xFF0A3CFF),
  ),
  AnalyticsCardData(
    id: 'weather_01',
    kind: CardKind.weather,
    titleTop: 'Weather',
    titleBottom: 'Today',
    value: '29',
    unitOrSub: 'Sun',
    location: 'New York',
    peekColorStart: Color(0xFFFF2A3B),
    peekColorEnd: Color(0xFFD91B5C),
  ),
  AnalyticsCardData(
    id: 'air_01',
    kind: CardKind.airQuality,
    titleTop: 'Air',
    titleBottom: 'Quality',
    value: '18',
    unitOrSub: 'AQI',
    location: 'New York',
    peekColorStart: Color(0xFF65A30D),
    peekColorEnd: Color(0xFF15803D),
  ),
  AnalyticsCardData(
    id: 'uv_01',
    kind: CardKind.uvIndex,
    titleTop: 'UV',
    titleBottom: 'Index',
    value: '04',
    unitOrSub: 'Moderate',
    location: 'New York',
    peekColorStart: Color(0xFFF59E0B),
    peekColorEnd: Color(0xFFEA580C),
  ),
];

class AnalyticsDeckScreen extends StatefulWidget {
  const AnalyticsDeckScreen({super.key});

  @override
  State<AnalyticsDeckScreen> createState() => _AnalyticsDeckScreenState();
}

class _AnalyticsDeckScreenState extends State<AnalyticsDeckScreen>
    with SingleTickerProviderStateMixin {
  late List<AnalyticsCardData> _cards;
  Offset _dragOffset = Offset.zero;
  late AnimationController _animController;
  Animation<Offset>? _slideAnimation;
  bool _isAnimatingOut = false;

  // -1.0 (left/dislike) to +1.0 (right/like)
  double _swipeProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _cards = List.from(_initialCards);
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 340),
    )..addListener(() {
      if (_slideAnimation != null) {
        setState(() {
          _dragOffset = _slideAnimation!.value;
          _swipeProgress = (_dragOffset.dx / 160).clamp(-1.0, 1.0);
        });
      }
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_isAnimatingOut) return;
    setState(() {
      _dragOffset += details.delta;
      _swipeProgress = (_dragOffset.dx / 160).clamp(-1.0, 1.0);
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (_isAnimatingOut) return;
    final velocityX = details.velocity.pixelsPerSecond.dx;
    if (_dragOffset.dx > 110 || velocityX > 700) {
      _triggerSwipe(isLike: true);
    } else if (_dragOffset.dx < -110 || velocityX < -700) {
      _triggerSwipe(isLike: false);
    } else {
      _springBack();
    }
  }

  void _springBack() {
    final simulation = SpringSimulation(
      const SpringDescription(mass: 1, stiffness: 320, damping: 24),
      0.0,
      1.0,
      0.0,
    );
    _slideAnimation = Tween<Offset>(
      begin: _dragOffset,
      end: Offset.zero,
    ).animate(_animController);
    _animController.animateWith(simulation);
  }

  Future<void> _triggerSwipe({required bool isLike}) async {
    if (_isAnimatingOut || _cards.isEmpty) return;
    _isAnimatingOut = true;
    HapticFeedback.lightImpact();

    final screenWidth = MediaQuery.of(context).size.width;
    final targetX = isLike ? screenWidth * 1.35 : -screenWidth * 1.35;

    _slideAnimation = Tween<Offset>(
      begin: _dragOffset,
      end: Offset(targetX, _dragOffset.dy + 40),
    ).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );

    _animController.reset();
    await _animController.forward();

    setState(() {
      final popped = _cards.removeAt(0);
      _cards.add(popped);
      _dragOffset = Offset.zero;
      _swipeProgress = 0.0;
      _isAnimatingOut = false;
    });
  }

  void _openDetail(AnalyticsCardData card) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 420),
        reverseTransitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (_, animation, __) => FadeTransition(
          opacity: animation,
          child: AnalyticsDetailScreen(card: card),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final absProgress = _swipeProgress.abs();

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Top Header ("Analytics" + chevron)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Analytics',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: -0.6,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ],
              ),
            ),

            // Card Stack Deck
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: List.generate(
                    math.min(3, _cards.length),
                        (i) {
                      // idx == 0 is front card, idx == 1 is 2nd card, idx == 2 is last (3rd) card
                      final idx = math.min(3, _cards.length) - 1 - i;
                      final card = _cards[idx];

                      if (idx == 0) {
                        final angle = (_dragOffset.dx / 900).clamp(-0.22, 0.22);
                        return GestureDetector(
                          onPanUpdate: _onPanUpdate,
                          onPanEnd: _onPanEnd,
                          onTap: () => _openDetail(card),
                          child: Transform.translate(
                            offset: _dragOffset,
                            child: Transform.rotate(
                              angle: angle,
                              child: Stack(
                                children: [
                                  Hero(
                                    tag: card.id,
                                    child: Material(
                                      color: Colors.transparent,
                                      child: AiOsAnalyticsCard(data: card),
                                    ),
                                  ),
                                  if (_swipeProgress > 0.12)
                                    _SwipeStampBadge(
                                      label: 'SAVE',
                                      color: const Color(0xFF34D399),
                                      opacity: _swipeProgress,
                                      alignment: Alignment.topRight,
                                    ),
                                  if (_swipeProgress < -0.12)
                                    _SwipeStampBadge(
                                      label: 'SKIP',
                                      color: const Color(0xFFFF4D67),
                                      opacity: -_swipeProgress,
                                      alignment: Alignment.topRight,
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }

                      // Base resting values for 2nd card (idx == 1) and 3rd/last card (idx == 2)
                      final isSecond = idx == 1;
                      final baseTopOffset = isSecond ? -15.0 : -27.0;
                      final baseScale = isSecond ? 0.91 : 0.82;
                      final baseSlant = isSecond ? -0.022 : 0.028;
                      final baseOpacity = isSecond ? 0.78 : 0.44;
                      final radius = isSecond ? 32.0 : 28.0;

                      // Smoothly promote each back card as the front card is swiped
                      final topOffset = baseTopOffset + (absProgress * 12.0);
                      final scale = baseScale + ((1.0 - baseScale) * absProgress);
                      final slant = baseSlant * (1.0 - absProgress);
                      final opacity =
                      (baseOpacity + ((1.0 - baseOpacity) * absProgress))
                          .clamp(0.0, 1.0);

                      return Positioned.fill(
                        top: topOffset,
                        bottom: 24,
                        child: Opacity(
                          opacity: opacity,
                          child: Transform.rotate(
                            angle: slant,
                            alignment: Alignment.topCenter,
                            child: Transform.scale(
                              alignment: Alignment.topCenter,
                              scale: scale,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(radius),
                                  border: Border.all(
                                    color: Colors.white.withValues(
                                      alpha: isSecond ? 0.14 : 0.08,
                                    ),
                                    width: 1.0,
                                  ),
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      card.peekColorStart,
                                      card.peekColorEnd,
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // Bottom Action Bar (X Button, Curved Tick Dial, + Button)
            SizedBox(
              height: 98,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _CircleActionButton(
                      icon: Icons.close_rounded,
                      backgroundColor: const Color(0xFF1C1C1E),
                      iconColor: Colors.white,
                      borderColor: Colors.white.withValues(alpha: 0.14),
                      scale: _swipeProgress < 0
                          ? 1.0 + (-_swipeProgress * 0.16)
                          : 1.0,
                      onTap: () => _triggerSwipe(isLike: false),
                    ),
                    Expanded(
                      child: SizedBox(
                        height: 60,
                        child: CustomPaint(
                          painter: _CurvedTickDialPainter(
                            progress: _swipeProgress,
                          ),
                        ),
                      ),
                    ),
                    _CircleActionButton(
                      icon: Icons.add_rounded,
                      backgroundColor: Colors.white,
                      iconColor: Colors.black,
                      borderColor: Colors.white,
                      scale: _swipeProgress > 0
                          ? 1.0 + (_swipeProgress * 0.16)
                          : 1.0,
                      onTap: () => _triggerSwipe(isLike: true),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwipeStampBadge extends StatelessWidget {
  final String label;
  final Color color;
  final double opacity;
  final Alignment alignment;

  const _SwipeStampBadge({
    required this.label,
    required this.color,
    required this.opacity,
    required this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Align(
        alignment: alignment,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Opacity(
            opacity: opacity.clamp(0.0, 1.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: color, width: 1.5),
              ),
              child: Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final Color borderColor;
  final double scale;
  final VoidCallback onTap;

  const _CircleActionButton({
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    required this.borderColor,
    required this.scale,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: Material(
        color: backgroundColor,
        shape: CircleBorder(
          side: BorderSide(color: borderColor, width: 1.0),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 52,
            height: 52,
            child: Icon(icon, color: iconColor, size: 22),
          ),
        ),
      ),
    );
  }
}

/// Main visual card matching the exact Ai OS Version 2.0 aesthetic
class AiOsAnalyticsCard extends StatelessWidget {
  final AnalyticsCardData data;

  const AiOsAnalyticsCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(36),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(36),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.18),
            width: 1.0,
          ),
          gradient: _cardGradient(data.kind),
        ),
        child: Stack(
          children: [
            // Soft top-left & center glow overlay
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.0, -0.08),
                    radius: 0.85,
                    colors: [
                      Colors.black.withValues(alpha: 0.72),
                      Colors.black.withValues(alpha: 0.25),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            // Card Content
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Card Title (top left)
                  Text(
                    data.titleTop,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.15,
                    ),
                  ),
                  Text(
                    data.titleBottom,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.60),
                      height: 1.15,
                    ),
                  ),

                  const Spacer(),

                  // Specific Layout for Wind vs Weather/other cards
                  if (data.kind == CardKind.wind)
                    _WindCardBody(data: data)
                  else
                    _WeatherCardBody(data: data),

                  const Spacer(),

                  // Bottom Footer
                  if (data.kind == CardKind.wind)
                    _WindFooter()
                  else
                    _WeatherFooter(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Gradient _cardGradient(CardKind kind) {
    switch (kind) {
      case CardKind.wind:
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFB4C6FC),
            Color(0xFF0047FF),
            Color(0xFF061036),
            Color(0xFF285CFF),
          ],
          stops: [0.0, 0.35, 0.72, 1.0],
        );
      case CardKind.weather:
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFF2A3B),
            Color(0xFF7D0A2E),
            Color(0xFF2A0518),
            Color(0xFFD91B5C),
          ],
          stops: [0.0, 0.32, 0.70, 1.0],
        );
      case CardKind.airQuality:
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF84CC16),
            Color(0xFF064E3B),
            Color(0xFF022C22),
            Color(0xFF10B981),
          ],
        );
      case CardKind.uvIndex:
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFBBF24),
            Color(0xFF9A3412),
            Color(0xFF2B0E05),
            Color(0xFFEA580C),
          ],
        );
    }
  }
}

class _WindCardBody extends StatelessWidget {
  final AnalyticsCardData data;
  const _WindCardBody({required this.data});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            data.unitOrSub,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.65),
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 52,
            width: 96,
            child: CustomPaint(
              painter: _DotMatrixPainter(text: data.value),
            ),
          ),
          const SizedBox(height: 28),
          SizedBox(
            width: 210,
            height: 210,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(184, 184),
                  painter: _WindCompassPainter(),
                ),
                Positioned(
                  top: 0,
                  child: Text('N', style: _dirStyle),
                ),
                Positioned(
                  bottom: 0,
                  child: Text('S', style: _dirStyle),
                ),
                Positioned(
                  left: 0,
                  child: Text('W', style: _dirStyle),
                ),
                Positioned(
                  right: 0,
                  child: Text('E', style: _dirStyle),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  TextStyle get _dirStyle => TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: Colors.white.withValues(alpha: 0.65),
  );
}

class _WeatherCardBody extends StatelessWidget {
  final AnalyticsCardData data;
  const _WeatherCardBody({required this.data});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(width: 14),
              SizedBox(
                height: 64,
                width: 118,
                child: CustomPaint(
                  painter: _DotMatrixPainter(text: data.value),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 2, left: 2),
                width: 13,
                height: 16,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            data.unitOrSub,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            data.location,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.68),
            ),
          ),
          const SizedBox(height: 46),
          SizedBox(
            width: 240,
            height: 90,
            child: CustomPaint(
              painter: _SunArcPainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class _WindFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 52,
          width: double.infinity,
          child: CustomPaint(
            painter: _DottedWavePainter(),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('01:30', style: _timeStyle),
            Text('06:30', style: _timeStyle),
            Text('11:30', style: _timeStyle),
          ],
        ),
      ],
    );
  }

  TextStyle get _timeStyle => TextStyle(
    fontSize: 11,
    color: Colors.white.withValues(alpha: 0.65),
    fontWeight: FontWeight.w500,
  );
}

class _WeatherFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '6:14',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Text(
              'Sunrise',
              style: TextStyle(
                fontSize: 11,
                color: Colors.white.withValues(alpha: 0.65),
              ),
            ),
          ],
        ),
        Column(
          children: [
            const Icon(Icons.wb_sunny_outlined, color: Colors.white, size: 18),
            const SizedBox(height: 3),
            Text(
              'Good Sun',
              style: TextStyle(
                fontSize: 11,
                color: Colors.white.withValues(alpha: 0.85),
              ),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              '17:21',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Text(
              'Sunset',
              style: TextStyle(
                fontSize: 11,
                color: Colors.white.withValues(alpha: 0.65),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Detail screen opened with Hero transition when tapping a card
class AnalyticsDetailScreen extends StatelessWidget {
  final AnalyticsCardData card;
  const AnalyticsDetailScreen({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${card.titleTop} ${card.titleBottom}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Hero(
                  tag: card.id,
                  child: Material(
                    color: Colors.transparent,
                    child: AiOsAnalyticsCard(data: card),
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

// =============================================================================
// CUSTOM PAINTERS
// =============================================================================

class _CurvedTickDialPainter extends CustomPainter {
  final double progress;
  _CurvedTickDialPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    const tickCount = 25;
    final center = Offset(size.width / 2, size.height + 68);
    const radius = 92.0;

    for (int i = 0; i < tickCount; i++) {
      final t = i / (tickCount - 1);
      final angle = -math.pi * 0.78 + t * (math.pi * 0.56);
      final distFromCenter = (t - 0.5).abs() * 2;
      final tickLen = 10.0 - distFromCenter * 4.0;
      final alpha = (0.75 - distFromCenter * 0.62).clamp(0.08, 0.85);

      final start = Offset(
        center.dx + (radius - tickLen) * math.cos(angle),
        center.dy + (radius - tickLen) * math.sin(angle),
      );
      final end = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );

      final paint = Paint()
        ..color = Colors.white.withValues(alpha: alpha)
        ..strokeWidth = 1.2
        ..strokeCap = StrokeCap.round;

      canvas.drawLine(start, end, paint);
    }

    final dotAngle = -math.pi / 2 + (progress * 0.45);
    const dotRadius = radius - 22.0;
    final dotPos = Offset(
      center.dx + dotRadius * math.cos(dotAngle),
      center.dy + dotRadius * math.sin(dotAngle),
    );

    canvas.drawCircle(
      dotPos,
      3.4,
      Paint()..color = const Color(0xFFFACC15),
    );
  }

  @override
  bool shouldRepaint(covariant _CurvedTickDialPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _WindCompassPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final sweepPaint = Paint()
      ..shader = const SweepGradient(
        startAngle: 0.0,
        endAngle: math.pi * 2,
        colors: [
          Color(0xFF0A1428),
          Color(0xFF1D3B62),
          Color(0xFF5D7A96),
          Color(0xFFEAF3FF),
          Color(0xFF0A1428),
        ],
        stops: [0.0, 0.28, 0.55, 0.88, 1.0],
      ).createShader(rect);

    canvas.drawCircle(center, radius, sweepPaint);

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = Colors.white.withValues(alpha: 0.25),
    );

    canvas.drawLine(
      center,
      Offset(center.dx + radius, center.dy),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SunArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final baseY = size.height * 0.72;
    final path = Path()
      ..moveTo(0, baseY)
      ..quadraticBezierTo(size.width * 0.2, baseY, size.width * 0.3, baseY - 26)
      ..quadraticBezierTo(size.width * 0.5, 4, size.width * 0.7, baseY - 26)
      ..quadraticBezierTo(size.width * 0.8, baseY, size.width, baseY);

    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = Colors.white.withValues(alpha: 0.82),
    );

    canvas.drawLine(
      Offset(0, baseY),
      Offset(size.width, baseY),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.16)
        ..strokeWidth = 1.0,
    );

    final sunPos = Offset(size.width * 0.56, 22);
    canvas.drawCircle(sunPos, 6.5, Paint()..color = Colors.white);
    canvas.drawCircle(
      sunPos,
      11.5,
      Paint()..color = Colors.white.withValues(alpha: 0.25),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DottedWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const dotCount = 26;
    for (int i = 0; i < dotCount; i++) {
      final t = i / (dotCount - 1);
      final x = t * size.width;
      final y = size.height * 0.6 +
          math.sin(t * math.pi * 1.4) * (size.height * 0.28);
      final alpha = i == 22 ? 1.0 : 0.45;
      canvas.drawCircle(
        Offset(x, y),
        1.4,
        Paint()..color = Colors.white.withValues(alpha: alpha),
      );
    }

    final markerX = size.width * 0.85;
    canvas.drawLine(
      Offset(markerX, 10),
      Offset(markerX, size.height - 6),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.45)
        ..strokeWidth = 1.2,
    );
    canvas.drawCircle(Offset(markerX, 10), 2.5, Paint()..color = Colors.white);
    canvas.drawCircle(
      Offset(markerX, size.height - 6),
      2.5,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 5x7 LED dot-matrix digit renderer matching the Ai OS typography
class _DotMatrixPainter extends CustomPainter {
  final String text;
  _DotMatrixPainter({required this.text});

  static const Map<String, List<String>> _glyphs = {
    '0': ['01110', '10001', '10011', '10101', '11001', '10001', '01110'],
    '1': ['00100', '01100', '00100', '00100', '00100', '00100', '01110'],
    '2': ['01110', '10001', '00001', '00110', '01000', '10000', '11111'],
    '3': ['11110', '00001', '00001', '01110', '00001', '00001', '11110'],
    '4': ['00010', '00110', '01010', '10010', '11111', '00010', '00010'],
    '5': ['11111', '10000', '11110', '00001', '00001', '10001', '01110'],
    '6': ['01110', '10000', '11110', '10001', '10001', '10001', '01110'],
    '7': ['11111', '00001', '00010', '00100', '01000', '01000', '01000'],
    '8': ['01110', '10001', '10001', '01110', '10001', '10001', '01110'],
    '9': ['01110', '10001', '10001', '01111', '00001', '00010', '01100'],
  };

  @override
  void paint(Canvas canvas, Size size) {
    final chars = text.split('');
    final totalCols = chars.length * 5 + (chars.length - 1) * 2;
    final cellW = size.width / totalCols;
    final cellH = size.height / 7;
    final dotR = math.min(cellW, cellH) * 0.36;

    final paint = Paint()..color = Colors.white;
    int colOffset = 0;

    for (final ch in chars) {
      final grid = _glyphs[ch] ?? _glyphs['0']!;
      for (int r = 0; r < 7; r++) {
        for (int c = 0; c < 5; c++) {
          if (grid[r][c] == '1') {
            final cx = (colOffset + c + 0.5) * cellW;
            final cy = (r + 0.5) * cellH;
            canvas.drawCircle(Offset(cx, cy), dotR, paint);
          }
        }
      }
      colOffset += 7;
    }
  }

  @override
  bool shouldRepaint(covariant _DotMatrixPainter oldDelegate) =>
      oldDelegate.text != text;
}
