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
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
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
  final String matchName;
  final int matchAge;
  final String matchTagline;
  final String bio;
  final List<String> interests;
  final List<List<Color>> galleryGradients;
  final List<String> galleryCaptions;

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
    required this.matchName,
    required this.matchAge,
    required this.matchTagline,
    required this.bio,
    required this.interests,
    required this.galleryGradients,
    required this.galleryCaptions,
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
    matchName: 'Elena',
    matchAge: 27,
    matchTagline: 'Coastal breeze chaser & late-night vinyl DJ',
    bio:
        'Always down for spontaneous rooftop sunsets, breezy ferry rides to Brooklyn, and finding the sharpest espresso in town.',
    interests: ['Sailing', 'Vinyl', 'Espresso', 'Film Photo'],
    galleryGradients: [
      [Color(0xFFB4C6FC), Color(0xFF0047FF), Color(0xFF061036)],
      [Color(0xFF38BDF8), Color(0xFF1D4ED8), Color(0xFF090D16)],
      [Color(0xFF818CF8), Color(0xFF312E81), Color(0xFF09090B)],
    ],
    galleryCaptions: [
      '01 · Breezy harbor walk at dusk',
      '02 · Spinning ambient sets in Williamsburg',
      '03 · Morning wind & iced oat latte',
    ],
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
    matchName: 'Sora',
    matchAge: 26,
    matchTagline: 'Golden-hour architect & weekend road-tripper',
    bio:
        'Chasing 29°C sunny days, warm evening walks, and honest conversations. Looking for someone intentional, curious, and playful.',
    interests: ['Golden Hour', 'Architecture', 'Running', 'Street Food'],
    galleryGradients: [
      [Color(0xFFFF2A3B), Color(0xFF7D0A2E), Color(0xFF2A0518)],
      [Color(0xFFFB7185), Color(0xFF9F1239), Color(0xFF1F0610)],
      [Color(0xFFF97316), Color(0xFF831843), Color(0xFF180814)],
    ],
    galleryCaptions: [
      '01 · Warm sun & rooftop shadows',
      '02 · Sunset run along the river',
      '03 · Late dinner & good company',
    ],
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
    matchName: 'Maya',
    matchAge: 28,
    matchTagline: 'Botanical illustrator & trail hiker',
    bio:
        'Fresh air mornings, quiet bookshops, and farmers markets on Sundays. Let’s trade playlists and plan a cabin weekend.',
    interests: ['Trail Hikes', 'Botanicals', 'Indie Books', 'Matcha'],
    galleryGradients: [
      [Color(0xFF84CC16), Color(0xFF064E3B), Color(0xFF022C22)],
      [Color(0xFF34D399), Color(0xFF065F46), Color(0xFF042F2E)],
      [Color(0xFFA3E635), Color(0xFF166534), Color(0xFF052E16)],
    ],
    galleryCaptions: [
      '01 · Crisp morning air in the park',
      '02 · Sketching plants by the window',
      '03 · Weekend greenery escape',
    ],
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
    matchName: 'Leo',
    matchAge: 29,
    matchTagline: 'Ceramicist & surf-curious city dweller',
    bio:
        'Moderate sun, creative energy, and zero rush. Into handmade tableware, thrift finds, and cooking pasta from scratch.',
    interests: ['Ceramics', 'Cooking', 'Thrift Hunting', 'Jazz'],
    galleryGradients: [
      [Color(0xFFFBBF24), Color(0xFF9A3412), Color(0xFF2B0E05)],
      [Color(0xFFF59E0B), Color(0xFF7C2D12), Color(0xFF1C0A04)],
      [Color(0xFFFDE047), Color(0xFFB45309), Color(0xFF271204)],
    ],
    galleryCaptions: [
      '01 · Studio light on fresh clay',
      '02 · Sunday sauce from scratch',
      '03 · Vinyl & warm amber evenings',
    ],
  ),
];

/// Full live configuration model for customizing the entire card stack
class DeckStyleConfig {
  // Index 0 (Front Card)
  bool frontFillRemaining;
  double frontWidthFactor;
  double frontHeightFactor;
  double frontVerticalOffset;
  double frontRadius;

  // Global deck spacing
  double horizontalPadding;
  double topGap;
  double bottomBarHeight;

  // Index 1 (Second Card behind)
  double secondWidthFactor;
  double secondTopOffset; // negative raises it above front card
  double secondSlant; // radians
  double secondDim;
  double secondOpacity;
  double secondRadius;

  // Index 2 (Third / Last Card behind)
  double thirdWidthFactor;
  double thirdTopOffset; // negative raises it above front card
  double thirdSlant; // radians
  double thirdDim;
  double thirdOpacity;
  double thirdRadius;

  DeckStyleConfig({
    this.frontFillRemaining = true,
    this.frontWidthFactor = 1.0,
    this.frontHeightFactor = 1.0,
    this.frontVerticalOffset = 0.0,
    this.frontRadius = 36.0,
    this.horizontalPadding = 16.0,
    this.topGap = 18.0,
    this.bottomBarHeight = 75.0,
    this.secondWidthFactor = 0.78,
    this.secondTopOffset = -15.0,
    this.secondSlant = 0.048,
    this.secondDim = 0.20,
    this.secondOpacity = 0.92,
    this.secondRadius = 28.0,
    this.thirdWidthFactor = 0.6,
    this.thirdTopOffset = -30.0,
    this.thirdSlant = 0.026,
    this.thirdDim = 0.54,
    this.thirdOpacity = 0.62,
    this.thirdRadius = 30.0,
  });

  void reset() {
    frontFillRemaining = true;
    frontWidthFactor = 1.0;
    frontHeightFactor = 1.0;
    frontVerticalOffset = 0.0;
    frontRadius = 36.0;
    horizontalPadding = 16.0;
    topGap = 18.0;
    bottomBarHeight = 90.0;
    secondWidthFactor = 0.94;
    secondTopOffset = -11.0;
    secondSlant = -0.018;
    secondDim = 0.20;
    secondOpacity = 0.92;
    secondRadius = 34.0;
    thirdWidthFactor = 0.86;
    thirdTopOffset = -20.0;
    thirdSlant = 0.026;
    thirdDim = 0.54;
    thirdOpacity = 0.62;
    thirdRadius = 30.0;
  }

  String toDartSnippet() =>
      '''
DeckStyleConfig(
  frontFillRemaining: $frontFillRemaining,
  frontWidthFactor: ${frontWidthFactor.toStringAsFixed(2)},
  frontHeightFactor: ${frontHeightFactor.toStringAsFixed(2)},
  frontVerticalOffset: ${frontVerticalOffset.toStringAsFixed(1)},
  frontRadius: ${frontRadius.toStringAsFixed(1)},
  horizontalPadding: ${horizontalPadding.toStringAsFixed(1)},
  topGap: ${topGap.toStringAsFixed(1)},
  bottomBarHeight: ${bottomBarHeight.toStringAsFixed(1)},
  secondWidthFactor: ${secondWidthFactor.toStringAsFixed(2)},
  secondTopOffset: ${secondTopOffset.toStringAsFixed(1)},
  secondSlant: ${secondSlant.toStringAsFixed(3)},
  secondDim: ${secondDim.toStringAsFixed(2)},
  secondOpacity: ${secondOpacity.toStringAsFixed(2)},
  secondRadius: ${secondRadius.toStringAsFixed(1)},
  thirdWidthFactor: ${thirdWidthFactor.toStringAsFixed(2)},
  thirdTopOffset: ${thirdTopOffset.toStringAsFixed(1)},
  thirdSlant: ${thirdSlant.toStringAsFixed(3)},
  thirdDim: ${thirdDim.toStringAsFixed(2)},
  thirdOpacity: ${thirdOpacity.toStringAsFixed(2)},
  thirdRadius: ${thirdRadius.toStringAsFixed(1)},
)''';
}

class AnalyticsDeckScreen extends StatefulWidget {
  const AnalyticsDeckScreen({super.key});

  @override
  State<AnalyticsDeckScreen> createState() => _AnalyticsDeckScreenState();
}

class _AnalyticsDeckScreenState extends State<AnalyticsDeckScreen>
    with SingleTickerProviderStateMixin {
  late List<AnalyticsCardData> _cards;
  final DeckStyleConfig _cfg = DeckStyleConfig();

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
    _animController =
        AnimationController(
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

    _slideAnimation =
        Tween<Offset>(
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
        transitionDuration: const Duration(milliseconds: 440),
        reverseTransitionDuration: const Duration(milliseconds: 360),
        pageBuilder: (_, animation, __) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: AnalyticsDetailScreen(
              card: card,
              cardRadius: _cfg.frontRadius,
            ),
          );
        },
      ),
    );
  }

  void _openCustomizerSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.12),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            void update(VoidCallback fn) {
              setState(fn);
              setModalState(() {});
            }

            return DraggableScrollableSheet(
              initialChildSize: 0.44,
              minChildSize: 0.22,
              maxChildSize: 0.85,
              expand: false,
              builder: (_, scrollController) {
                return Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF141416).withValues(alpha: 0.96),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                    border: Border(
                      top: BorderSide(
                        color: Colors.white.withValues(alpha: 0.16),
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      // Sheet handle & header
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 10, 12, 8),
                        child: Column(
                          children: [
                            Container(
                              width: 40,
                              height: 4,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.28),
                                borderRadius: BorderRadius.circular(99),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                const Text(
                                  'Deck Controls',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                const Spacer(),
                                TextButton(
                                  onPressed: () {
                                    Clipboard.setData(
                                      ClipboardData(text: _cfg.toDartSnippet()),
                                    );
                                    ScaffoldMessenger.of(
                                      this.context,
                                    ).showSnackBar(
                                      const SnackBar(
                                        content: Text('Copied DeckStyleConfig'),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  },
                                  child: const Text('Copy'),
                                ),
                                TextButton(
                                  onPressed: () => update(_cfg.reset),
                                  child: const Text('Reset'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1, color: Colors.white12),
                      Expanded(
                        child: ListView(
                          controller: scrollController,
                          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
                          children: [
                            const _SectionLabel('Front Card (Index 0)'),
                            SwitchListTile.adaptive(
                              contentPadding: EdgeInsets.zero,
                              title: const Text(
                                'Fill remaining space',
                                style: TextStyle(fontSize: 14),
                              ),
                              subtitle: Text(
                                'Auto-fits height & width like the reference',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.55),
                                ),
                              ),
                              value: _cfg.frontFillRemaining,
                              onChanged: (v) =>
                                  update(() => _cfg.frontFillRemaining = v),
                            ),
                            if (!_cfg.frontFillRemaining) ...[
                              _TuningSlider(
                                label: 'Width %',
                                value: _cfg.frontWidthFactor,
                                min: 0.65,
                                max: 1.0,
                                display:
                                    '${(_cfg.frontWidthFactor * 100).round()}%',
                                onChanged: (v) =>
                                    update(() => _cfg.frontWidthFactor = v),
                              ),
                              _TuningSlider(
                                label: 'Height %',
                                value: _cfg.frontHeightFactor,
                                min: 0.55,
                                max: 1.0,
                                display:
                                    '${(_cfg.frontHeightFactor * 100).round()}%',
                                onChanged: (v) =>
                                    update(() => _cfg.frontHeightFactor = v),
                              ),
                            ],
                            _TuningSlider(
                              label: 'Raise / Lower',
                              value: _cfg.frontVerticalOffset,
                              min: -40,
                              max: 40,
                              display:
                                  '${_cfg.frontVerticalOffset.toStringAsFixed(0)} px',
                              onChanged: (v) =>
                                  update(() => _cfg.frontVerticalOffset = v),
                            ),
                            _TuningSlider(
                              label: 'Corner Radius',
                              value: _cfg.frontRadius,
                              min: 12,
                              max: 52,
                              display: '${_cfg.frontRadius.round()} px',
                              onChanged: (v) =>
                                  update(() => _cfg.frontRadius = v),
                            ),
                            const SizedBox(height: 12),
                            const _SectionLabel('Deck Spacing'),
                            _TuningSlider(
                              label: 'Side Padding',
                              value: _cfg.horizontalPadding,
                              min: 4,
                              max: 40,
                              display: '${_cfg.horizontalPadding.round()} px',
                              onChanged: (v) =>
                                  update(() => _cfg.horizontalPadding = v),
                            ),
                            _TuningSlider(
                              label: 'Top Gap',
                              value: _cfg.topGap,
                              min: 0,
                              max: 60,
                              display: '${_cfg.topGap.round()} px',
                              onChanged: (v) => update(() => _cfg.topGap = v),
                            ),
                            _TuningSlider(
                              label: 'Bottom Bar Height',
                              value: _cfg.bottomBarHeight,
                              min: 68,
                              max: 130,
                              display: '${_cfg.bottomBarHeight.round()} px',
                              onChanged: (v) =>
                                  update(() => _cfg.bottomBarHeight = v),
                            ),
                            const SizedBox(height: 12),
                            const _SectionLabel('2nd Card Behind (Index 1)'),
                            _TuningSlider(
                              label: 'Width %',
                              value: _cfg.secondWidthFactor,
                              min: 0.65,
                              max: 1.0,
                              display:
                                  '${(_cfg.secondWidthFactor * 100).round()}%',
                              onChanged: (v) =>
                                  update(() => _cfg.secondWidthFactor = v),
                            ),
                            _TuningSlider(
                              label: 'Raise / Lower',
                              value: _cfg.secondTopOffset,
                              min: -50,
                              max: 20,
                              display:
                                  '${_cfg.secondTopOffset.toStringAsFixed(0)} px',
                              onChanged: (v) =>
                                  update(() => _cfg.secondTopOffset = v),
                            ),
                            _TuningSlider(
                              label: 'Slant',
                              value: _cfg.secondSlant,
                              min: -0.14,
                              max: 0.14,
                              display:
                                  '${(_cfg.secondSlant * 180 / math.pi).toStringAsFixed(1)}°',
                              onChanged: (v) =>
                                  update(() => _cfg.secondSlant = v),
                            ),
                            _TuningSlider(
                              label: 'Dim Overlay',
                              value: _cfg.secondDim,
                              min: 0.0,
                              max: 0.85,
                              display: '${(_cfg.secondDim * 100).round()}%',
                              onChanged: (v) =>
                                  update(() => _cfg.secondDim = v),
                            ),
                            _TuningSlider(
                              label: 'Opacity',
                              value: _cfg.secondOpacity,
                              min: 0.2,
                              max: 1.0,
                              display: '${(_cfg.secondOpacity * 100).round()}%',
                              onChanged: (v) =>
                                  update(() => _cfg.secondOpacity = v),
                            ),
                            _TuningSlider(
                              label: 'Corner Radius',
                              value: _cfg.secondRadius,
                              min: 12,
                              max: 52,
                              display: '${_cfg.secondRadius.round()} px',
                              onChanged: (v) =>
                                  update(() => _cfg.secondRadius = v),
                            ),
                            const SizedBox(height: 12),
                            const _SectionLabel('3rd Card Behind (Index 2)'),
                            _TuningSlider(
                              label: 'Width %',
                              value: _cfg.thirdWidthFactor,
                              min: 0.55,
                              max: 0.98,
                              display:
                                  '${(_cfg.thirdWidthFactor * 100).round()}%',
                              onChanged: (v) =>
                                  update(() => _cfg.thirdWidthFactor = v),
                            ),
                            _TuningSlider(
                              label: 'Raise / Lower',
                              value: _cfg.thirdTopOffset,
                              min: -70,
                              max: 10,
                              display:
                                  '${_cfg.thirdTopOffset.toStringAsFixed(0)} px',
                              onChanged: (v) =>
                                  update(() => _cfg.thirdTopOffset = v),
                            ),
                            _TuningSlider(
                              label: 'Slant',
                              value: _cfg.thirdSlant,
                              min: -0.18,
                              max: 0.18,
                              display:
                                  '${(_cfg.thirdSlant * 180 / math.pi).toStringAsFixed(1)}°',
                              onChanged: (v) =>
                                  update(() => _cfg.thirdSlant = v),
                            ),
                            _TuningSlider(
                              label: 'Dim Overlay',
                              value: _cfg.thirdDim,
                              min: 0.0,
                              max: 0.9,
                              display: '${(_cfg.thirdDim * 100).round()}%',
                              onChanged: (v) => update(() => _cfg.thirdDim = v),
                            ),
                            _TuningSlider(
                              label: 'Opacity',
                              value: _cfg.thirdOpacity,
                              min: 0.1,
                              max: 1.0,
                              display: '${(_cfg.thirdOpacity * 100).round()}%',
                              onChanged: (v) =>
                                  update(() => _cfg.thirdOpacity = v),
                            ),
                            _TuningSlider(
                              label: 'Corner Radius',
                              value: _cfg.thirdRadius,
                              min: 12,
                              max: 52,
                              display: '${_cfg.thirdRadius.round()} px',
                              onChanged: (v) =>
                                  update(() => _cfg.thirdRadius = v),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final absProgress = _swipeProgress.abs().clamp(0.0, 1.0);
    final visibleCount = math.min(3, _cards.length);

    return Scaffold(
      backgroundColor: Colors.black,
      // appBar: AppBar(
      //   backgroundColor: Colors.black,
      //   elevation: 0,
      //   scrolledUnderElevation: 0,
      //   centerTitle: false,
      //   titleSpacing: 24,
      //   toolbarHeight: 60,
      //   title: const Text(
      //     'Analytics',
      //     style: TextStyle(
      //       fontSize: 28,
      //       fontWeight: FontWeight.w700,
      //       color: Colors.white,
      //       letterSpacing: -0.6,
      //     ),
      //   ),
      //   actions: [
      //     IconButton(
      //       tooltip: 'Customize deck',
      //       onPressed: _openCustomizerSheet,
      //       icon: const Icon(
      //         Icons.tune_rounded,
      //         color: Colors.white,
      //         size: 22,
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.only(right: 16),
      //       child: IconButton(
      //         onPressed: () {},
      //         icon: const Icon(
      //           Icons.keyboard_arrow_down_rounded,
      //           color: Colors.white,
      //           size: 26,
      //         ),
      //       ),
      //     ),
      //   ],
      // ),
      body: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 20, 20),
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
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Customize deck',
                          onPressed: _openCustomizerSheet,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 40,
                            minHeight: 40,
                          ),
                          icon: const Icon(
                            Icons.tune_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 4),
                        IconButton(
                          onPressed: () {},
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 40,
                            minHeight: 40,
                          ),
                          icon: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: _cfg.topGap),

              // Card Stack Deck
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final deckW = math.max(
                      180.0,
                      constraints.maxWidth - (_cfg.horizontalPadding * 2),
                    );
                    final bottomPad = math.min(
                      18.0,
                      constraints.maxHeight * 0.032,
                    );
                    final availCardH = math.max(
                      180.0,
                      constraints.maxHeight - bottomPad,
                    );

                    final frontW = _cfg.frontFillRemaining
                        ? deckW
                        : deckW * _cfg.frontWidthFactor;
                    final frontH = _cfg.frontFillRemaining
                        ? availCardH
                        : availCardH * _cfg.frontHeightFactor;
                    final frontTop =
                        ((availCardH - frontH) / 2) + _cfg.frontVerticalOffset;

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: _cfg.horizontalPadding,
                      ),
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.topCenter,
                        children: List.generate(visibleCount, (i) {
                          final idx = visibleCount - 1 - i;
                          final card = _cards[idx];

                          if (idx == 0) {
                            final angle = (_dragOffset.dx / 900).clamp(
                              -0.22,
                              0.22,
                            );
                            return Positioned(
                              top: frontTop,
                              width: frontW,
                              height: frontH,
                              child: GestureDetector(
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
                                            child: AiOsAnalyticsCard(
                                              data: card,
                                              borderRadius: _cfg.frontRadius,
                                            ),
                                          ),
                                        ),
                                        if (_swipeProgress > 0.12)
                                          _SwipeStampBadge(
                                            label: 'LIKE',
                                            color: const Color(0xFF34D399),
                                            opacity: _swipeProgress,
                                            alignment: Alignment.topRight,
                                          ),
                                        if (_swipeProgress < -0.12)
                                          _SwipeStampBadge(
                                            label: 'NOPE',
                                            color: const Color(0xFFFF4D67),
                                            opacity: -_swipeProgress,
                                            alignment: Alignment.topRight,
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }

                          final isSecond = idx == 1;

                          final startWidth =
                              deckW *
                              (isSecond
                                  ? _cfg.secondWidthFactor
                                  : _cfg.thirdWidthFactor);
                          final endWidth = isSecond
                              ? frontW
                              : deckW * _cfg.secondWidthFactor;
                          final cardWidth =
                              startWidth +
                              ((endWidth - startWidth) * absProgress);

                          final startTop =
                              frontTop +
                              (isSecond
                                  ? _cfg.secondTopOffset
                                  : _cfg.thirdTopOffset);
                          final endTop = isSecond
                              ? frontTop
                              : frontTop + _cfg.secondTopOffset;
                          final topOffset =
                              startTop + ((endTop - startTop) * absProgress);

                          final startSlant = isSecond
                              ? _cfg.secondSlant
                              : _cfg.thirdSlant;
                          final endSlant = isSecond ? 0.0 : _cfg.secondSlant;
                          final slant =
                              startSlant +
                              ((endSlant - startSlant) * absProgress);

                          final startDim = isSecond
                              ? _cfg.secondDim
                              : _cfg.thirdDim;
                          final endDim = isSecond ? 0.0 : _cfg.secondDim;
                          final dimAlpha =
                              (startDim + ((endDim - startDim) * absProgress))
                                  .clamp(0.0, 0.9);

                          final startOpacity = isSecond
                              ? _cfg.secondOpacity
                              : _cfg.thirdOpacity;
                          final endOpacity = isSecond
                              ? 1.0
                              : _cfg.secondOpacity;
                          final cardOpacity =
                              (startOpacity +
                                      ((endOpacity - startOpacity) *
                                          absProgress))
                                  .clamp(0.0, 1.0);

                          final radius = isSecond
                              ? _cfg.secondRadius
                              : _cfg.thirdRadius;

                          return Positioned(
                            top: topOffset,
                            width: cardWidth,
                            height: frontH,
                            child: Opacity(
                              opacity: cardOpacity,
                              child: Transform.rotate(
                                angle: slant,
                                alignment: Alignment.topCenter,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(radius),
                                  child: ColoredBox(
                                    color: Colors.black,
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        AiOsAnalyticsCard(
                                          data: card,
                                          borderRadius: radius,
                                        ),
                                        IgnorePointer(
                                          child: ColoredBox(
                                            color: Colors.black.withValues(
                                              alpha: dimAlpha,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    );
                  },
                ),
              ),

              // Bottom Action Bar (X Button, Curved Tick Dial, + Button)
              SizedBox(
                height: _cfg.bottomBarHeight,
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
                          height: 56,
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
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.1,
          color: Colors.white.withValues(alpha: 0.55),
        ),
      ),
    );
  }
}

class _TuningSlider extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final String display;
  final ValueChanged<double> onChanged;

  const _TuningSlider({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.display,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 110,
          child: Text(
            label,
            style: const TextStyle(fontSize: 13, color: Colors.white),
          ),
        ),
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 2.5,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
            ),
            child: Slider(
              value: value.clamp(min, max),
              min: min,
              max: max,
              onChanged: onChanged,
            ),
          ),
        ),
        SizedBox(
          width: 52,
          child: Text(
            display,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 12,
              fontFeatures: const [FontFeature.tabularFigures()],
              color: Colors.white.withValues(alpha: 0.72),
            ),
          ),
        ),
      ],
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
        shape: CircleBorder(side: BorderSide(color: borderColor, width: 1.0)),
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

/// Main visual card matching the exact Ai OS Version 2.0 aesthetic & responsive sizing
class AiOsAnalyticsCard extends StatelessWidget {
  final AnalyticsCardData data;
  final double borderRadius;

  const AiOsAnalyticsCard({
    super.key,
    required this.data,
    this.borderRadius = 36.0,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.18),
            width: 1.0,
          ),
          gradient: _cardGradient(data.kind),
        ),
        child: Stack(
          children: [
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
            LayoutBuilder(
              builder: (context, constraints) {
                final hPad = (constraints.maxWidth * 0.062).clamp(14.0, 24.0);
                final vPad = (constraints.maxHeight * 0.036).clamp(12.0, 24.0);

                return Padding(
                  padding: EdgeInsets.fromLTRB(hPad, vPad, hPad, vPad),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                      if (data.kind == CardKind.wind)
                        _WindCardBody(data: data)
                      else
                        _WeatherCardBody(data: data),
                      const Spacer(),
                      if (data.kind == CardKind.wind)
                        _WindFooter()
                      else
                        _WeatherFooter(),
                    ],
                  ),
                );
              },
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
    return LayoutBuilder(
      builder: (context, constraints) {
        final availH = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : 320.0;
        final compassSize = (availH * 0.56).clamp(96.0, 200.0);
        final dotHeight = (availH * 0.15).clamp(32.0, 52.0);
        final gap = (availH * 0.06).clamp(6.0, 24.0);

        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
              const SizedBox(height: 4),
              SizedBox(
                height: dotHeight,
                width: dotHeight * 1.85,
                child: CustomPaint(
                  painter: _DotMatrixPainter(text: data.value),
                ),
              ),
              SizedBox(height: gap),
              SizedBox(
                width: compassSize + 24,
                height: compassSize + 24,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: Size(compassSize, compassSize),
                      painter: _WindCompassPainter(),
                    ),
                    Positioned(top: 0, child: Text('N', style: _dirStyle)),
                    Positioned(bottom: 0, child: Text('S', style: _dirStyle)),
                    Positioned(left: 0, child: Text('W', style: _dirStyle)),
                    Positioned(right: 0, child: Text('E', style: _dirStyle)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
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
    return LayoutBuilder(
      builder: (context, constraints) {
        final availH = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : 320.0;
        final dotHeight = (availH * 0.18).clamp(36.0, 64.0);
        final arcHeight = (availH * 0.24).clamp(48.0, 90.0);
        final midGap = (availH * 0.04).clamp(6.0, 18.0);
        final arcGap = (availH * 0.09).clamp(12.0, 42.0);

        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: 12),
                  SizedBox(
                    height: dotHeight,
                    width: dotHeight * 1.84,
                    child: CustomPaint(
                      painter: _DotMatrixPainter(text: data.value),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 2, left: 2),
                    width: 12,
                    height: 15,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                  ),
                ],
              ),
              SizedBox(height: midGap),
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
                  fontSize: 13,
                  color: Colors.white.withValues(alpha: 0.68),
                ),
              ),
              SizedBox(height: arcGap),
              SizedBox(
                width: 220,
                height: arcHeight,
                child: CustomPaint(painter: _SunArcPainter()),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _WindFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 44,
          width: double.infinity,
          child: CustomPaint(painter: _DottedWavePainter()),
        ),
        const SizedBox(height: 6),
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
            const SizedBox(height: 2),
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

/// Scrollable dating profile screen opened with Hero transition when tapping a card
class AnalyticsDetailScreen extends StatelessWidget {
  final AnalyticsCardData card;
  final double cardRadius;

  const AnalyticsDetailScreen({
    super.key,
    required this.card,
    this.cardRadius = 36.0,
  });

  @override
  Widget build(BuildContext context) {
    final screenH = MediaQuery.of(context).size.height;
    final heroCardHeight = (screenH * 0.56).clamp(320.0, 480.0);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Colors.white,
            size: 28,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          '${card.matchName}, ${card.matchAge}',
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Chip(
              backgroundColor: const Color(0xFF1C1C1E),
              side: BorderSide(color: Colors.white.withValues(alpha: 0.14)),
              label: Text(
                '${card.titleTop} · ${card.value}',
                style: const TextStyle(fontSize: 12, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Hero(
                  tag: card.id,
                  child: Material(
                    color: Colors.transparent,
                    child: SizedBox(
                      height: heroCardHeight,
                      child: AiOsAnalyticsCard(
                        data: card,
                        borderRadius: cardRadius,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111113),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.12),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${card.matchName}, ${card.matchAge}',
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.location_on_outlined,
                            size: 16,
                            color: Colors.white.withValues(alpha: 0.65),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            card.location,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withValues(alpha: 0.65),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        card.matchTagline,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withValues(alpha: 0.72),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        card.bio,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.5,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: card.interests
                            .map(
                              (tag) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.12),
                                  ),
                                ),
                                child: Text(
                                  tag,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    'Moments & Gallery',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ...List.generate(card.galleryGradients.length, (index) {
                  final colors = card.galleryGradients[index];
                  final caption = card.galleryCaptions[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.14),
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: colors,
                        ),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.55),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              caption,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ]),
            ),
          ),
        ],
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

    canvas.drawCircle(dotPos, 3.4, Paint()..color = const Color(0xFFFACC15));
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

    final sunPos = Offset(
      size.width * 0.56,
      math.min(22.0, size.height * 0.28),
    );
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
      final y =
          size.height * 0.6 +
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
      Offset(markerX, 8),
      Offset(markerX, size.height - 6),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.45)
        ..strokeWidth = 1.2,
    );
    canvas.drawCircle(Offset(markerX, 8), 2.5, Paint()..color = Colors.white);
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
