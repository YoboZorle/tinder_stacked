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
  runApp(const MatchDeckApp());
}

class MatchDeckApp extends StatelessWidget {
  const MatchDeckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Discover',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
      home: const MatchDeckScreen(),
    );
  }
}

class DatingPrompt {
  final String question;
  final String answer;

  const DatingPrompt({required this.question, required this.answer});
}

class UserPhoto {
  final String url;
  final String caption;
  final List<Color> fallbackGradient;

  const UserPhoto({
    required this.url,
    required this.caption,
    required this.fallbackGradient,
  });
}

class DatingProfileData {
  final String id;
  final String name;
  final int age;
  final String city;
  final String distanceLabel;
  final String intention;
  final int compatibilityPercent;
  final String headline;
  final String bio;
  final List<String> interests;
  final Map<String, String> aboutDetails;
  final List<DatingPrompt> prompts;
  final List<UserPhoto> photos;
  final List<Color> accentGradient;

  const DatingProfileData({
    required this.id,
    required this.name,
    required this.age,
    required this.city,
    required this.distanceLabel,
    required this.intention,
    required this.compatibilityPercent,
    required this.headline,
    required this.bio,
    required this.interests,
    required this.aboutDetails,
    required this.prompts,
    required this.photos,
    required this.accentGradient,
  });
}

const List<DatingProfileData> _initialProfiles = [
  DatingProfileData(
    id: 'cindy_33',
    name: 'Cindy',
    age: 33,
    city: 'Brooklyn, NY',
    distanceLabel: '3 km away',
    intention: 'Long-term relationship',
    compatibilityPercent: 95,
    headline: 'Art director · Sunday bakery runs & film photography',
    bio:
        'Looking for someone emotionally grounded, funny without trying too hard, and down for unhurried weekend mornings, live jazz, and spontaneous coastal drives.',
    interests: [
      'Film Photography',
      'Jazz Bars',
      'Sourdough & Coffee',
      'Art Galleries',
      'Pilates',
      'Road Trips',
    ],
    aboutDetails: {
      'Looking for': 'Long-term partner',
      'Work': 'Brand & Art Director',
      'Height': '5\'6" (168 cm)',
      'Languages': 'English, Mandarin',
      'Drinking': 'Wine / cocktails socially',
      'Smoking': 'Never',
    },
    prompts: [
      DatingPrompt(
        question: 'A green flag I always notice',
        answer:
            'You tip well, stay calm when plans shift, and actually listen to the second half of a story.',
      ),
      DatingPrompt(
        question: 'Our ideal Sunday together',
        answer:
            'Croissants and iced lattes at 9:30 AM, wandering a small gallery, then cooking dinner with good music playing.',
      ),
      DatingPrompt(
        question: 'Two truths and a lie',
        answer:
            'I once shot a magazine cover on a disposable camera, I make killer garlic noodles, and I can run a sub-25 5K.',
      ),
    ],
    photos: [
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=900&q=80',
        caption: '01 · Golden hour by the water',
        fallbackGradient: [
          Color(0xFF4F46E5),
          Color(0xFF1E1B4B),
          Color(0xFF09090B),
        ],
      ),
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=900&q=80',
        caption: '02 · Laughing between frames in the studio',
        fallbackGradient: [
          Color(0xFF7C3AED),
          Color(0xFF311042),
          Color(0xFF09090B),
        ],
      ),
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=900&q=80',
        caption: '03 · Morning espresso before a shoot',
        fallbackGradient: [
          Color(0xFF2563EB),
          Color(0xFF0F172A),
          Color(0xFF050507),
        ],
      ),
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=900&q=80',
        caption: '04 · Late evening city lights',
        fallbackGradient: [
          Color(0xFF9333EA),
          Color(0xFF1E1B4B),
          Color(0xFF09090B),
        ],
      ),
    ],
    accentGradient: [Color(0xFF2563EB), Color(0xFF1E1B4B), Color(0xFF09090B)],
  ),
  DatingProfileData(
    id: 'sora_28',
    name: 'Sora',
    age: 28,
    city: 'Manhattan, NY',
    distanceLabel: '5 km away',
    intention: 'Serious & intentional',
    compatibilityPercent: 91,
    headline: 'Architect · Rooftop sunsets & late-night ramen',
    bio:
        'Spent my twenties sketching buildings and collecting travel notebooks. Hoping to meet someone warm, curious, and up for both quiet nights in and lively dinners.',
    interests: [
      'Architecture',
      'Ramen & Izakaya',
      'Morning Runs',
      'Vinyl Records',
      'Design Books',
    ],
    aboutDetails: {
      'Looking for': 'Serious relationship',
      'Work': 'Architectural Designer',
      'Height': '5\'8" (173 cm)',
      'Languages': 'English, Japanese',
      'Drinking': 'Craft beer & sake',
      'Smoking': 'Never',
    },
    prompts: [
      DatingPrompt(
        question: 'My go-to first date spot',
        answer:
            'A cozy corner table at a wine or cocktail bar where we can actually hear each other talk.',
      ),
      DatingPrompt(
        question: 'What I geek out over',
        answer:
            'How natural light moves through a room at 5 PM, and finding hidden neighborhood spots.',
      ),
    ],
    photos: [
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=900&q=80',
        caption: '01 · Warm afternoon light',
        fallbackGradient: [
          Color(0xFFBE123C),
          Color(0xFF4C0519),
          Color(0xFF09090B),
        ],
      ),
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=900&q=80',
        caption: '02 · Out after an exhibition opening',
        fallbackGradient: [
          Color(0xFFE11D48),
          Color(0xFF3F0D1A),
          Color(0xFF09090B),
        ],
      ),
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?auto=format&fit=crop&w=900&q=80',
        caption: '03 · Weekend walk downtown',
        fallbackGradient: [
          Color(0xFF9F1239),
          Color(0xFF2B0712),
          Color(0xFF09090B),
        ],
      ),
    ],
    accentGradient: [Color(0xFFE11D48), Color(0xFF4C0519), Color(0xFF09090B)],
  ),
  DatingProfileData(
    id: 'maya_30',
    name: 'Maya',
    age: 30,
    city: 'Williamsburg, NY',
    distanceLabel: '2 km away',
    intention: 'Relationship & adventures',
    compatibilityPercent: 89,
    headline: 'Botanical illustrator · Trail hikes & farmers markets',
    bio:
        'Plant nerd, indie bookshop browser, and weekend hiker. I value kindness, good banter, and building something steady with someone who loves exploring.',
    interests: [
      'Trail Hikes',
      'Botanicals',
      'Indie Bookstores',
      'Matcha',
      'Farmers Markets',
    ],
    aboutDetails: {
      'Looking for': 'Long-term relationship',
      'Work': 'Illustrator & Printmaker',
      'Height': '5\'5" (165 cm)',
      'Languages': 'English, Spanish',
      'Drinking': 'Matcha & natural wine',
      'Smoking': 'Never',
    },
    prompts: [
      DatingPrompt(
        question: 'Best way to win me over',
        answer:
            'Bring me to a local bookstore, pick out a book for me, and let me pick one for you.',
      ),
      DatingPrompt(
        question: 'My ideal weekend trip',
        answer:
            'Upstate cabin, foggy morning hike, muddy boots, and cooking a big pot of soup at night.',
      ),
    ],
    photos: [
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?auto=format&fit=crop&w=900&q=80',
        caption: '01 · Crisp morning air outside',
        fallbackGradient: [
          Color(0xFF059669),
          Color(0xFF064E3B),
          Color(0xFF09090B),
        ],
      ),
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?auto=format&fit=crop&w=900&q=80',
        caption: '02 · Daylight in the studio',
        fallbackGradient: [
          Color(0xFF10B981),
          Color(0xFF022C22),
          Color(0xFF09090B),
        ],
      ),
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=900&q=80',
        caption: '03 · Post-market coffee break',
        fallbackGradient: [
          Color(0xFF047857),
          Color(0xFF062C22),
          Color(0xFF09090B),
        ],
      ),
    ],
    accentGradient: [Color(0xFF059669), Color(0xFF064E3B), Color(0xFF09090B)],
  ),
  DatingProfileData(
    id: 'leo_31',
    name: 'Leo',
    age: 31,
    city: 'Greenpoint, NY',
    distanceLabel: '4 km away',
    intention: 'Open to serious',
    compatibilityPercent: 92,
    headline: 'Ceramicist · Handmade pasta, thrift finds & jazz',
    bio:
        'Spend my days shaping clay and my evenings cooking from scratch or hunting for vintage records. Looking for someone genuine, warm, and easy to talk to.',
    interests: [
      'Ceramics',
      'Cooking From Scratch',
      'Thrift Hunting',
      'Jazz',
      'Surfing',
    ],
    aboutDetails: {
      'Looking for': 'Open to a serious relationship',
      'Work': 'Ceramicist & Studio Lead',
      'Height': '6\'0" (183 cm)',
      'Languages': 'English, Italian',
      'Drinking': 'Red wine & espresso',
      'Smoking': 'Never',
    },
    prompts: [
      DatingPrompt(
        question: 'What I’ll cook for you on date three',
        answer:
            'Fresh tagliatelle with slow-simmered pomodoro, burrata, and crusty sourdough.',
      ),
      DatingPrompt(
        question: 'I’m weirdly competitive about',
        answer:
            'Finding the best vintage jacket in a thrift rack and trivia nights.',
      ),
    ],
    photos: [
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=900&q=80',
        caption: '01 · Studio break in warm light',
        fallbackGradient: [
          Color(0xFFD97706),
          Color(0xFF78350F),
          Color(0xFF09090B),
        ],
      ),
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=900&q=80',
        caption: '02 · Saturday afternoon in the city',
        fallbackGradient: [
          Color(0xFFEA580C),
          Color(0xFF431407),
          Color(0xFF09090B),
        ],
      ),
      UserPhoto(
        url:
            'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=900&q=80',
        caption: '03 · Dressed up for dinner',
        fallbackGradient: [
          Color(0xFFB45309),
          Color(0xFF271204),
          Color(0xFF09090B),
        ],
      ),
    ],
    accentGradient: [Color(0xFFD97706), Color(0xFF78350F), Color(0xFF09090B)],
  ),
];

/// Full live configuration model for customizing the entire card stack
class DeckStyleConfig {
  bool frontFillRemaining;
  double frontWidthFactor;
  double frontHeightFactor;
  double frontVerticalOffset;
  double frontRadius;

  double horizontalPadding;
  double topGap;
  double bottomBarHeight;

  double secondWidthFactor;
  double secondTopOffset;
  double secondSlant;
  double secondDim;
  double secondRadius;

  double thirdWidthFactor;
  double thirdTopOffset;
  double thirdSlant;
  double thirdDim;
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
    this.secondTopOffset = -20.0,
    this.secondSlant = 0.058,
    this.secondDim = 0.20,
    this.secondRadius = 22.0,
    this.thirdWidthFactor = 0.58,
    this.thirdTopOffset = -35.0,
    this.thirdSlant = -0.026,
    this.thirdDim = 0.62,
    this.thirdRadius = 18.0,
  });

  void reset() {
    frontFillRemaining = true;
    frontWidthFactor = 1.0;
    frontHeightFactor = 1.0;
    frontVerticalOffset = 0.0;
    frontRadius = 36.0;
    horizontalPadding = 16.0;
    topGap = 18.0;
    bottomBarHeight = 75.0;
    secondWidthFactor = 0.78;
    secondTopOffset = -20.0;
    secondSlant = 0.058;
    secondDim = 0.20;
    secondRadius = 22.0;
    thirdWidthFactor = 0.58;
    thirdTopOffset = -35.0;
    thirdSlant = -0.026;
    thirdDim = 0.62;
    thirdRadius = 18.0;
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
  secondRadius: ${secondRadius.toStringAsFixed(1)},
  thirdWidthFactor: ${thirdWidthFactor.toStringAsFixed(2)},
  thirdTopOffset: ${thirdTopOffset.toStringAsFixed(1)},
  thirdSlant: ${thirdSlant.toStringAsFixed(3)},
  thirdDim: ${thirdDim.toStringAsFixed(2)},
  thirdRadius: ${thirdRadius.toStringAsFixed(1)},
)''';
}

/// Smart image helper that decodes at optimal pixel dimensions and pre-caches
class SmartProfileImage extends StatelessWidget {
  final String url;
  final List<Color> fallbackGradient;
  final int? targetWidth;
  final int? targetHeight;

  const SmartProfileImage({
    super.key,
    required this.url,
    required this.fallbackGradient,
    this.targetWidth,
    this.targetHeight,
  });

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context).clamp(1.0, 3.0);
    final cacheW = targetWidth != null ? (targetWidth! * dpr).round() : null;
    final cacheH = targetHeight != null ? (targetHeight! * dpr).round() : null;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: fallbackGradient,
        ),
      ),
      child: Image.network(
        url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        cacheWidth: cacheW,
        cacheHeight: cacheH,
        gaplessPlayback: true,
        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class MatchDeckScreen extends StatefulWidget {
  const MatchDeckScreen({super.key});

  @override
  State<MatchDeckScreen> createState() => _MatchDeckScreenState();
}

class _MatchDeckScreenState extends State<MatchDeckScreen>
    with SingleTickerProviderStateMixin {
  late List<DatingProfileData> _profiles;
  final List<DatingProfileData> _likedProfiles = [];
  final DeckStyleConfig _cfg = DeckStyleConfig();
  final Set<String> _precachedUrls = {};

  Offset _dragOffset = Offset.zero;
  late AnimationController _animController;
  Animation<Offset>? _slideAnimation;
  bool _isAnimatingOut = false;

  double _swipeProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _profiles = List.from(_initialProfiles);
    _animController =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 280),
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
  void didChangeDependencies() {
    super.didChangeDependencies();
    _precacheUpcomingDeckImages();
  }

  void _precacheUpcomingDeckImages() {
    if (!mounted || _profiles.isEmpty) return;
    final size = MediaQuery.sizeOf(context);
    final dpr = MediaQuery.devicePixelRatioOf(context).clamp(1.0, 3.0);
    final decodeW = (size.width * dpr).round();
    final decodeH = (size.height * 0.75 * dpr).round();

    for (final profile in _profiles.take(3)) {
      if (profile.photos.isNotEmpty) {
        final primaryUrl = profile.photos.first.url;
        if (_precachedUrls.add(primaryUrl)) {
          precacheImage(
            ResizeImage(
              NetworkImage(primaryUrl),
              width: decodeW,
              height: decodeH,
            ),
            context,
          ).catchError((_) {});
        }
      }
    }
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
      const SpringDescription(mass: 1, stiffness: 340, damping: 25),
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
    if (_isAnimatingOut || _profiles.isEmpty) return;
    _isAnimatingOut = true;
    HapticFeedback.lightImpact();

    final screenWidth = MediaQuery.of(context).size.width;
    final targetX = isLike ? screenWidth * 1.35 : -screenWidth * 1.35;

    _slideAnimation =
        Tween<Offset>(
          begin: _dragOffset,
          end: Offset(targetX, _dragOffset.dy + 28),
        ).animate(
          CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
        );

    _animController.reset();
    await _animController.forward();

    if (!mounted) return;
    setState(() {
      final popped = _profiles.removeAt(0);
      if (isLike && !_likedProfiles.any((p) => p.id == popped.id)) {
        _likedProfiles.add(popped);
      }
      _profiles.add(popped);
      _dragOffset = Offset.zero;
      _swipeProgress = 0.0;
      _slideAnimation = null;
      _isAnimatingOut = false;
    });
    _precacheUpcomingDeckImages();
  }

  void _openProfileDetail(DatingProfileData profile) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 380),
        reverseTransitionDuration: const Duration(milliseconds: 320),
        pageBuilder: (_, animation, __) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: UserProfileDetailScreen(
              profile: profile,
              cardRadius: _cfg.frontRadius,
              onLike: () {
                Navigator.of(context).pop();
                if (_profiles.isNotEmpty && _profiles.first.id == profile.id) {
                  _triggerSwipe(isLike: true);
                }
              },
              onPass: () {
                Navigator.of(context).pop();
                if (_profiles.isNotEmpty && _profiles.first.id == profile.id) {
                  _triggerSwipe(isLike: false);
                }
              },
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
                  ),
                  child: Column(
                    children: [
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
    final visibleCount = math.min(3, _profiles.length);

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Clean header without AppBar so swipes never clip under an AppBar
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 6, 20, 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Flexible(
                          child: Text(
                            'Discover',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.6,
                            ),
                          ),
                        ),
                        if (_likedProfiles.isNotEmpty) ...[
                          const SizedBox(width: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '${_likedProfiles.length} liked',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ],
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
                        tooltip: 'Preview profile',
                        onPressed: () {
                          if (_profiles.isNotEmpty) {
                            _openProfileDetail(_profiles.first);
                          }
                        },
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

            SizedBox(height: math.max(0.0, _cfg.topGap)),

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
                    220.0,
                    constraints.maxHeight - bottomPad,
                  );

                  final frontW = _cfg.frontFillRemaining
                      ? deckW
                      : (deckW * _cfg.frontWidthFactor).clamp(160.0, deckW);
                  final frontH = _cfg.frontFillRemaining
                      ? availCardH
                      : (availCardH * _cfg.frontHeightFactor).clamp(
                          200.0,
                          availCardH,
                        );
                  final frontTop =
                      ((availCardH - frontH) / 2) + _cfg.frontVerticalOffset;

                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: math.max(0.0, _cfg.horizontalPadding),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.topCenter,
                      children: List.generate(visibleCount, (i) {
                        final idx = visibleCount - 1 - i;
                        final profile = _profiles[idx];

                        if (idx == 0) {
                          final angle = (_dragOffset.dx / 900).clamp(
                            -0.22,
                            0.22,
                          );
                          return Positioned(
                            key: ValueKey('deck_${profile.id}'),
                            top: frontTop,
                            width: frontW,
                            height: frontH,
                            child: GestureDetector(
                              onPanUpdate: _onPanUpdate,
                              onPanEnd: _onPanEnd,
                              onTap: () => _openProfileDetail(profile),
                              child: Transform.translate(
                                offset: _dragOffset,
                                child: Transform.rotate(
                                  angle: angle,
                                  child: Stack(
                                    children: [
                                      Hero(
                                        tag: profile.id,
                                        child: Material(
                                          color: Colors.transparent,
                                          child: DatingHomeCard(
                                            profile: profile,
                                            borderRadius: _cfg.frontRadius,
                                            isBackCard: false,
                                          ),
                                        ),
                                      ),
                                      if (_swipeProgress > 0.12)
                                        _SwipeStampBadge(
                                          label: 'LIKE',
                                          color: const Color(0xFF34D399),
                                          opacity: _swipeProgress,
                                        ),
                                      if (_swipeProgress < -0.12)
                                        _SwipeStampBadge(
                                          label: 'PASS',
                                          color: const Color(0xFFFF4D67),
                                          opacity: -_swipeProgress,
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
                            (startWidth +
                                    ((endWidth - startWidth) * absProgress))
                                .clamp(120.0, deckW);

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

                        final startRadius = isSecond
                            ? _cfg.secondRadius
                            : _cfg.thirdRadius;
                        final endRadius = isSecond
                            ? _cfg.frontRadius
                            : _cfg.secondRadius;
                        final radius = math.max(
                          0.0,
                          startRadius +
                              ((endRadius - startRadius) * absProgress),
                        );

                        // Pure dimming overlay on solid black base (no Opacity widget, no borders)
                        return Positioned(
                          key: ValueKey('deck_${profile.id}'),
                          top: topOffset,
                          width: cardWidth,
                          height: frontH,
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
                                    DatingHomeCard(
                                      profile: profile,
                                      borderRadius: radius,
                                      isBackCard: true,
                                    ),
                                    if (dimAlpha > 0.001)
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
                        );
                      }),
                    ),
                  );
                },
              ),
            ),

            // Bottom Action Bar (Pass Button, Curved Tick Dial, Like Button)
            SizedBox(
              height: math.max(64.0, _cfg.bottomBarHeight),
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
                      icon: Icons.favorite_rounded,
                      backgroundColor: Colors.white,
                      iconColor: Colors.black,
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
            overflow: TextOverflow.ellipsis,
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
          width: 56,
          child: Text(
            display,
            textAlign: TextAlign.right,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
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

  const _SwipeStampBadge({
    required this.label,
    required this.color,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Align(
        alignment: Alignment.topRight,
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Opacity(
            opacity: opacity.clamp(0.0, 1.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(20),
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
  final double scale;
  final VoidCallback onTap;

  const _CircleActionButton({
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    required this.scale,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: Material(
        color: backgroundColor,
        shape: const CircleBorder(),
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

/// Home deck card: single primary photo per card, photo-count indicator,
/// intention, bio, prompt, and interests—no Tinder bars or borderlines.
class DatingHomeCard extends StatelessWidget {
  final DatingProfileData profile;
  final double borderRadius;
  final bool isBackCard;

  const DatingHomeCard({
    super.key,
    required this.profile,
    this.borderRadius = 36.0,
    this.isBackCard = false,
  });

  @override
  Widget build(BuildContext context) {
    final photo = profile.photos.isNotEmpty ? profile.photos.first : null;
    final photoCount = profile.photos.length;
    final prompt = profile.prompts.isNotEmpty ? profile.prompts.first : null;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: ColoredBox(
        color: Colors.black,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final w = constraints.maxWidth.isFinite
                ? constraints.maxWidth
                : 360.0;
            final h = constraints.maxHeight.isFinite
                ? constraints.maxHeight
                : 540.0;
            final compact = isBackCard || h < 340 || w < 240;
            final hPad = (w * 0.06).clamp(10.0, 22.0);
            final vPad = (h * 0.035).clamp(10.0, 22.0);

            return Stack(
              fit: StackFit.expand,
              children: [
                SmartProfileImage(
                  url: photo?.url ?? '',
                  fallbackGradient:
                      photo?.fallbackGradient ?? profile.accentGradient,
                  targetWidth: w.round(),
                  targetHeight: h.round(),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.45),
                        Colors.black.withValues(alpha: 0.06),
                        Colors.black.withValues(alpha: 0.68),
                        Colors.black.withValues(alpha: 0.94),
                      ],
                      stops: const [0.0, 0.36, 0.62, 1.0],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(hPad, vPad, hPad, vPad),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top row: Intention + Photo Count indicator
                      Row(
                        children: [
                          if (!compact)
                            Flexible(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.55),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  profile.intention,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          if (!compact) const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.58),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.photo_library_outlined,
                                  size: 12,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '$photoCount ${photoCount == 1 ? 'photo' : 'photos'}',
                                  maxLines: 1,
                                  softWrap: false,
                                  overflow: TextOverflow.fade,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const Spacer(),

                      // Name, age, location & details
                      Text(
                        '${profile.name}, ${profile.age}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: compact ? 18 : 28,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: -0.5,
                          height: 1.1,
                        ),
                      ),

                      if (!compact) ...[
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 13,
                              color: Colors.white.withValues(alpha: 0.72),
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                '${profile.city} · ${profile.distanceLabel}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.78),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          profile.bio,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.35,
                            color: Colors.white.withValues(alpha: 0.90),
                          ),
                        ),
                        if (prompt != null && h > 420) ...[
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.55),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  prompt.question,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white.withValues(alpha: 0.62),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  prompt.answer,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: profile.interests.take(3).map((tag) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                tag,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Full user profile screen reached via Hero transition; includes full multi-photo
/// viewer, bio, intention, about details, prompts, and interests.
class UserProfileDetailScreen extends StatefulWidget {
  final DatingProfileData profile;
  final double cardRadius;
  final VoidCallback? onLike;
  final VoidCallback? onPass;

  const UserProfileDetailScreen({
    super.key,
    required this.profile,
    this.cardRadius = 36.0,
    this.onLike,
    this.onPass,
  });

  @override
  State<UserProfileDetailScreen> createState() =>
      _UserProfileDetailScreenState();
}

class _UserProfileDetailScreenState extends State<UserProfileDetailScreen> {
  int _photoIndex = 0;

  void _selectPhoto(int index) {
    if (widget.profile.photos.isEmpty) return;
    setState(() {
      _photoIndex = index.clamp(0, widget.profile.photos.length - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.profile;
    final screenH = MediaQuery.sizeOf(context).height;
    final heroHeight = (screenH * 0.52).clamp(300.0, 450.0);
    final activePhoto = p.photos.isNotEmpty
        ? p.photos[_photoIndex.clamp(0, p.photos.length - 1)]
        : null;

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
          '${p.name}, ${p.age}',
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
              side: BorderSide.none,
              label: Text(
                '${p.compatibilityPercent}% Match',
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
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Hero Photo Card
                Hero(
                  tag: p.id,
                  child: Material(
                    color: Colors.transparent,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(widget.cardRadius),
                      child: SizedBox(
                        height: heroHeight,
                        width: double.infinity,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            SmartProfileImage(
                              url: activePhoto?.url ?? '',
                              fallbackGradient:
                                  activePhoto?.fallbackGradient ??
                                  p.accentGradient,
                            ),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withValues(alpha: 0.78),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: 20,
                              right: 20,
                              bottom: 18,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${p.name}, ${p.age}',
                                    style: const TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                    ),
                                  ),
                                  if (activePhoto != null) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      activePhoto.caption,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.white.withValues(
                                          alpha: 0.85,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Interactive Photo Switcher Strip
                if (p.photos.isNotEmpty)
                  SizedBox(
                    height: 78,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: p.photos.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final photo = p.photos[index];
                        final isSelected = index == _photoIndex;
                        return GestureDetector(
                          onTap: () => _selectPhoto(index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 160),
                            width: 64,
                            padding: EdgeInsets.all(isSelected ? 2 : 0),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(17),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: SmartProfileImage(
                                url: photo.url,
                                fallbackGradient: photo.fallbackGradient,
                                targetWidth: 96,
                                targetHeight: 116,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                const SizedBox(height: 18),

                // Intention & Bio
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111113),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              p.intention,
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.06),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '${p.city} · ${p.distanceLabel}',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: Colors.white.withValues(alpha: 0.75),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        p.headline,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white.withValues(alpha: 0.78),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        p.bio,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.5,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // About Details
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111113),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ABOUT ${p.name.toUpperCase()}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                          color: Colors.white.withValues(alpha: 0.55),
                        ),
                      ),
                      const SizedBox(height: 14),
                      ...p.aboutDetails.entries.map((entry) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 112,
                                child: Text(
                                  entry.key,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white.withValues(alpha: 0.58),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  entry.value,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Interests
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111113),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'INTERESTS',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                          color: Colors.white.withValues(alpha: 0.55),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: p.interests
                            .map(
                              (tag) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 13,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(999),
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

                const SizedBox(height: 16),

                // Prompts
                ...p.prompts.map((prompt) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF111113),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            prompt.question.toUpperCase(),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.9,
                              color: Colors.white.withValues(alpha: 0.55),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            prompt.answer,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              height: 1.45,
                              color: Colors.white,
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
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 14),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFF1C1C1E),
                    foregroundColor: Colors.white,
                    side: BorderSide.none,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  onPressed: widget.onPass ?? () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded, size: 20),
                  label: const Text('Pass'),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  onPressed: widget.onLike ?? () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.favorite_rounded, size: 20),
                  label: const Text('Like'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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
