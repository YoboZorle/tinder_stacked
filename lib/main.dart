import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import 'safespace_brand.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.black,
    ),
  );
  // Start downloading the first cards before the first frame is drawn.
  PhotoPreloader.instance.warm([
    for (final profile in _deckFromStart()) profile.photos.first.url,
    _signedInUser.photos.first.url,
  ]);
  await loadBrandFont();
  runApp(const SafeSpaceDeckApp());
}

class SafeSpaceDeckApp extends StatefulWidget {
  const SafeSpaceDeckApp({super.key});

  @override
  State<SafeSpaceDeckApp> createState() => _SafeSpaceDeckAppState();
}

class _SafeSpaceDeckAppState extends State<SafeSpaceDeckApp> {
  final SafeSpaceStore _store = SafeSpaceStore();

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeSpaceScope(
      store: _store,
      child: MaterialApp(
        title: 'SafeSpace',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: Colors.black,
          fontFamily: brandFont,
          fontFamilyFallback: brandFontFallback,
        ),
        // Large system text still grows, but not enough to break the cards.
        builder: (context, child) => MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.2,
          child: child!,
        ),
        home: const SafeSpaceShell(),
      ),
    );
  }
}

/// Which look a profile's lead photo has. Used by the "Photo Tone" control so
/// bright and dark cards can be reviewed together or separately.
enum PhotoTone { bright, dark }

const String _ux = 'https://images.unsplash.com/photo-';
const String _uq =
    '?auto=format&fit=crop&crop=faces&w=1080&h=2010&q=80';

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
  final String locationBadge;
  final String genotype;
  final String marriageTimeline;
  final int compatibilityPercent;
  final bool likesYou;
  final bool isVerified;
  final String headline;
  final String bio;
  final List<String> interests;
  final Map<String, String> aboutDetails;
  final List<DatingPrompt> prompts;
  final List<UserPhoto> photos;
  final List<Color> accentGradient;
  final PhotoTone photoTone;

  const DatingProfileData({
    required this.id,
    required this.name,
    required this.age,
    required this.locationBadge,
    required this.genotype,
    required this.marriageTimeline,
    required this.compatibilityPercent,
    this.likesYou = true,
    this.isVerified = true,
    required this.headline,
    required this.bio,
    required this.interests,
    required this.aboutDetails,
    required this.prompts,
    required this.photos,
    required this.accentGradient,
    this.photoTone = PhotoTone.bright,
  });
}
const List<DatingProfileData> _initialProfiles = [
  DatingProfileData(
    id: 'cindy_33',
    name: 'Cindy',
    age: 33,
    locationBadge: 'Brooklyn · NY',
    genotype: 'AA Genotype',
    marriageTimeline: 'MARRY WITHIN 2 YEARS',
    compatibilityPercent: 95,
    likesYou: true,
    isVerified: true,
    headline: 'Faith-grounded · Family first · Calm & intentional',
    bio:
    'Looking for a sincere, emotionally mature partner with shared values, family warmth, and clear intentions for marriage. Love unhurried mornings, good conversation, and building a peaceful home.',
    interests: [
      'Family First',
      'Faith & Gratitude',
      'Art & Design',
      'Home Cooking',
      'Road Trips',
      'Wellness',
    ],
    aboutDetails: {
      'Intention': 'Marriage within 2 years',
      'Genotype': 'AA',
      'Profession': 'Brand & Art Director',
      'Family values': 'Close to family · Wants children',
      'Languages': 'English, Mandarin',
      'Lifestyle': 'Calm, grounded, intentional',
    },
    prompts: [
      DatingPrompt(
        question: 'What a strong marriage looks like to me',
        answer:
        'Mutual respect, open communication, protecting each other’s peace, and growing together through every season.',
      ),
      DatingPrompt(
        question: 'Our ideal Sunday together',
        answer:
        'Morning coffee, a relaxed walk, family check-ins, and cooking a warm homemade dinner together.',
      ),
      DatingPrompt(
        question: 'Something people notice about me',
        answer:
        'I’m steady when things get hectic, thoughtful with small details, and genuinely warm.',
      ),
    ],
    photos: [
      UserPhoto(
        url: '${_ux}1513097633097-329a3a64e0d4$_uq',
        caption: '01 · White striped top',
        fallbackGradient: [
          Color(0xFFEFEAE3),
          Color(0xFFB7A797),
          Color(0xFF4B4038),
        ],
      ),
      UserPhoto(
        url:
        'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=1080&q=85',
        caption: '02 · Warm afternoon portrait',
        fallbackGradient: [
          Color(0xFFC7A98B),
          Color(0xFF6D4C41),
          Color(0xFF1A120E),
        ],
      ),
      UserPhoto(
        url:
        'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=1080&q=85',
        caption: '03 · Studio candid',
        fallbackGradient: [
          Color(0xFF8D6E63),
          Color(0xFF4E342E),
          Color(0xFF120C0A),
        ],
      ),
      UserPhoto(
        url:
        'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=1080&q=85',
        caption: '04 · Morning light',
        fallbackGradient: [
          Color(0xFFA1887F),
          Color(0xFF3E2723),
          Color(0xFF0E0908),
        ],
      ),
      UserPhoto(
        url:
        '${_ux}1562351778-a451cb11dc90$_uq',
        caption: '05 · Evening in the city',
        fallbackGradient: [
          Color(0xFF90A4AE),
          Color(0xFF37474F),
          Color(0xFF0D1113),
        ],
      ),
    ],
    accentGradient: [Color(0xFFC7A98B), Color(0xFF5D4037), Color(0xFF140E0B)],
  ),
  DatingProfileData(
    id: 'semanta_29',
    name: 'Semanta',
    age: 29,
    locationBadge: 'Cape Town · SA',
    genotype: 'AA Genotype',
    marriageTimeline: 'MARRY WITHIN 2 YEARS',
    compatibilityPercent: 87,
    likesYou: true,
    isVerified: true,
    headline: 'Joyful · Family-centered · Ready for commitment',
    bio:
    'Warm-hearted, faith-led, and serious about building a loving home. I value kindness, honesty, and a partner who brings joy and stability.',
    interests: [
      'Family Gatherings',
      'Faith & Purpose',
      'Fashion & Styling',
      'Sunday Lunch',
      'Travel',
    ],
    aboutDetails: {
      'Intention': 'Marriage within 2 years',
      'Genotype': 'AA',
      'Profession': 'Creative & Strategy Lead',
      'Family values': 'Family-oriented · Wants children',
      'Languages': 'English',
      'Lifestyle': 'Warm, expressive, intentional',
    },
    prompts: [
      DatingPrompt(
        question: 'A value I never compromise on',
        answer:
        'Integrity and kindness—how someone treats others when no one is watching.',
      ),
      DatingPrompt(
        question: 'My favorite kind of day',
        answer:
        'Good sunlight, laughter with loved ones, and a peaceful evening at home.',
      ),
    ],
    photos: [
      UserPhoto(
        url: '${_ux}1507152832244-10d45c7eda57$_uq',
        caption: '01 · Smiling in daylight',
        fallbackGradient: [
          Color(0xFFEBD9BC),
          Color(0xFFB48A5C),
          Color(0xFF4A331F),
        ],
      ),
      UserPhoto(
        url:
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=1080&q=85',
        caption: '02 · Studio portrait',
        fallbackGradient: [
          Color(0xFFD2B49C),
          Color(0xFF6E473B),
          Color(0xFF160E0B),
        ],
      ),
      UserPhoto(
        url:
        'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=1080&q=85',
        caption: '03 · Weekend styling',
        fallbackGradient: [
          Color(0xFFB39DDB),
          Color(0xFF4527A0),
          Color(0xFF120A24),
        ],
      ),
      UserPhoto(
        url:
        'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?auto=format&fit=crop&w=1080&q=85',
        caption: '04 · Golden hour walk',
        fallbackGradient: [
          Color(0xFFBCAAA4),
          Color(0xFF4E342E),
          Color(0xFF100A08),
        ],
      ),
    ],
    accentGradient: [Color(0xFFD2B49C), Color(0xFF5D4037), Color(0xFF140D0A)],
  ),
  DatingProfileData(
    id: 'amina_28',
    name: 'Amina',
    age: 28,
    locationBadge: 'Lagos · NG',
    genotype: 'AA Genotype',
    marriageTimeline: 'MARRY WITHIN 1–2 YEARS',
    compatibilityPercent: 92,
    likesYou: false,
    isVerified: true,
    headline: 'Architect · Thoughtful · Values peace & faith',
    bio:
    'Calm, ambitious, and deeply rooted in family values. Looking for an intentional partner who shares clear life goals and a gentle spirit.',
    interests: [
      'Architecture',
      'Faith & Reflection',
      'Books',
      'Tea & Coffee',
      'Family',
    ],
    aboutDetails: {
      'Intention': 'Marriage within 1–2 years',
      'Genotype': 'AA',
      'Profession': 'Architect',
      'Family values': 'Close-knit family · Wants children',
      'Languages': 'English, Yoruba',
      'Lifestyle': 'Calm, focused, warm',
    },
    prompts: [
      DatingPrompt(
        question: 'What home means to me',
        answer:
        'A sanctuary of calm, warmth, shared faith, and honest support.',
      ),
    ],
    photos: [
      UserPhoto(
        url: '${_ux}1611432579402-7037e3e2c1e4$_uq',
        caption: '01 · Yellow blazer, work day',
        fallbackGradient: [
          Color(0xFFF4D98A),
          Color(0xFFC89A3A),
          Color(0xFF543C12),
        ],
      ),
      UserPhoto(
        url:
        'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?auto=format&fit=crop&w=1080&q=85',
        caption: '02 · Daylight portrait',
        fallbackGradient: [
          Color(0xFFA5D6A7),
          Color(0xFF2E7D32),
          Color(0xFF0A1A0C),
        ],
      ),
      UserPhoto(
        url:
        'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?auto=format&fit=crop&w=1080&q=85',
        caption: '03 · Afternoon light',
        fallbackGradient: [
          Color(0xFF80CBC4),
          Color(0xFF00695C),
          Color(0xFF071715),
        ],
      ),
    ],
    accentGradient: [Color(0xFFA5D6A7), Color(0xFF2E7D32), Color(0xFF0A1A0C)],
  ),
];

/// More people for the home deck, chosen for a mix of bright and dark photos.
const List<DatingProfileData> _extraDeckProfiles = [
  DatingProfileData(
    id: 'zuri_27',
    name: 'Zuri',
    age: 27,
    locationBadge: 'Nairobi · KE',
    genotype: 'AA Genotype',
    marriageTimeline: 'MARRY WITHIN 2 YEARS',
    compatibilityPercent: 90,
    likesYou: true,
    photoTone: PhotoTone.dark,
    headline: 'City nights · Quiet faith · Big on loyalty',
    bio:
    'I work hard, pray harder, and I am ready to build something that lasts. Looking for a man who is consistent, kind, and clear about marriage.',
    interests: ['Faith', 'City Walks', 'Podcasts', 'Cooking', 'Savings Goals'],
    aboutDetails: {
      'Intention': 'Marriage within 2 years',
      'Genotype': 'AA',
      'Profession': 'Financial Analyst',
      'Family values': 'First of four · Wants children',
      'Languages': 'English, Swahili',
      'Lifestyle': 'Driven, private, loyal',
    },
    prompts: [
      DatingPrompt(
        question: 'I feel most loved when',
        answer: 'You keep your word on the small things, not only the big ones.',
      ),
      DatingPrompt(
        question: 'A question I would ask early',
        answer: 'How do you handle money when things are tight?',
      ),
    ],
    photos: [
      UserPhoto(
        url: '${_ux}1589156280159-27698a70f29e$_uq',
        caption: '01 · City at night',
        fallbackGradient: [
          Color(0xFF3B3A52),
          Color(0xFF1D1C2B),
          Color(0xFF08080D),
        ],
      ),
      UserPhoto(
        url: '${_ux}1611416457332-946853cc75d6$_uq',
        caption: '02 · The view I love',
        fallbackGradient: [
          Color(0xFF27344A),
          Color(0xFF131B29),
          Color(0xFF06090E),
        ],
      ),
    ],
    accentGradient: [Color(0xFF3B3A52), Color(0xFF1D1C2B), Color(0xFF08080D)],
  ),
  DatingProfileData(
    id: 'naledi_31',
    name: 'Naledi',
    age: 31,
    locationBadge: 'Johannesburg · SA',
    genotype: 'AA Genotype',
    marriageTimeline: 'MARRY WITHIN 1–2 YEARS',
    compatibilityPercent: 88,
    likesYou: false,
    photoTone: PhotoTone.dark,
    headline: 'Style with substance · Rooted · Direct',
    bio:
    'I know what I want and I say it kindly. Looking for a partner who leads with character, enjoys good clothes and good food, and wants a family.',
    interests: ['Fashion', 'Live Music', 'Family First', 'Travel', 'Fitness'],
    aboutDetails: {
      'Intention': 'Marriage within 1–2 years',
      'Genotype': 'AA',
      'Profession': 'Fashion Buyer',
      'Family values': 'Close to my mum · Wants children',
      'Languages': 'English, Setswana',
      'Lifestyle': 'Stylish, active, direct',
    },
    prompts: [
      DatingPrompt(
        question: 'My non-negotiable',
        answer: 'Honesty early, even when it is uncomfortable.',
      ),
    ],
    photos: [
      UserPhoto(
        url: '${_ux}1764674112417-4f1a2a67e197$_uq',
        caption: '01 · Against the dark wall',
        fallbackGradient: [
          Color(0xFF4A3B36),
          Color(0xFF241B18),
          Color(0xFF0B0807),
        ],
      ),
      UserPhoto(
        url: '${_ux}1514439827219-9137a0b99245$_uq',
        caption: '02 · After hours',
        fallbackGradient: [
          Color(0xFF3A3046),
          Color(0xFF1C1724),
          Color(0xFF08070B),
        ],
      ),
    ],
    accentGradient: [Color(0xFF4A3B36), Color(0xFF241B18), Color(0xFF0B0807)],
  ),
  DatingProfileData(
    id: 'temi_30',
    name: 'Temi',
    age: 30,
    locationBadge: 'Abuja · NG',
    genotype: 'AS Genotype',
    marriageTimeline: 'MARRY WITHIN 2 YEARS',
    compatibilityPercent: 93,
    likesYou: true,
    headline: 'Sunny · Prayerful · Loves a full house',
    bio:
    'Paediatric nurse with a loud laugh and a soft heart. I want a home where friends drop by, children feel safe, and we pray together.',
    interests: ['Hosting', 'Faith & Family', 'Gardening', 'Baking', 'Volunteering'],
    aboutDetails: {
      'Intention': 'Marriage within 2 years',
      'Genotype': 'AS',
      'Profession': 'Paediatric Nurse',
      'Family values': 'Big family · Wants children',
      'Languages': 'English, Yoruba',
      'Lifestyle': 'Warm, social, prayerful',
    },
    prompts: [
      DatingPrompt(
        question: 'Sundays at my place',
        answer: 'Church, jollof, and at least six people who did not call first.',
      ),
      DatingPrompt(
        question: 'I am looking for',
        answer: 'A calm man with a plan and a sense of humour.',
      ),
    ],
    photos: [
      UserPhoto(
        url: '${_ux}1758178309498-036c3d7d73b3$_uq',
        caption: '01 · Outdoors, all smiles',
        fallbackGradient: [
          Color(0xFFE9D8B4),
          Color(0xFFB08B57),
          Color(0xFF4A3620),
        ],
      ),
      UserPhoto(
        url: '${_ux}1763570645098-371723617ee9$_uq',
        caption: '02 · Cooking with family',
        fallbackGradient: [
          Color(0xFFE3C7A6),
          Color(0xFF9C7048),
          Color(0xFF3B281A),
        ],
      ),
    ],
    accentGradient: [Color(0xFFE9D8B4), Color(0xFFB08B57), Color(0xFF4A3620)],
  ),
  DatingProfileData(
    id: 'selam_28',
    name: 'Selam',
    age: 28,
    locationBadge: 'Addis Ababa · ET',
    genotype: 'AA Genotype',
    marriageTimeline: 'MARRY WITHIN 2 YEARS',
    compatibilityPercent: 85,
    likesYou: false,
    photoTone: PhotoTone.dark,
    headline: 'Soft-spoken · Reader · Coffee ceremony host',
    bio:
    'I like slow evenings, deep conversations, and people who listen. Hoping to meet someone patient who is serious about marriage and family.',
    interests: ['Coffee', 'Books', 'Photography', 'Faith', 'Slow Living'],
    aboutDetails: {
      'Intention': 'Marriage within 2 years',
      'Genotype': 'AA',
      'Profession': 'Documentary Editor',
      'Family values': 'Traditional · Wants children',
      'Languages': 'English, Amharic',
      'Lifestyle': 'Quiet, creative, thoughtful',
    },
    prompts: [
      DatingPrompt(
        question: 'The way to my heart',
        answer: 'Ask a second question. Most people stop at the first.',
      ),
    ],
    photos: [
      UserPhoto(
        url: '${_ux}1720022785516-9653ead7180c$_uq',
        caption: '01 · Low light, green knit',
        fallbackGradient: [
          Color(0xFF2F4034),
          Color(0xFF17211B),
          Color(0xFF070A08),
        ],
      ),
      UserPhoto(
        url: '${_ux}1596098823457-74e360fcd023$_uq',
        caption: '02 · Coffee, always',
        fallbackGradient: [
          Color(0xFF5B4636),
          Color(0xFF2B2019),
          Color(0xFF0C0907),
        ],
      ),
    ],
    accentGradient: [Color(0xFF2F4034), Color(0xFF17211B), Color(0xFF070A08)],
  ),
  DatingProfileData(
    id: 'adaeze_29',
    name: 'Adaeze',
    age: 29,
    locationBadge: 'London · UK',
    genotype: 'AA Genotype',
    marriageTimeline: 'MARRY WITHIN 2 YEARS',
    compatibilityPercent: 91,
    likesYou: true,
    headline: 'Diaspora · Playful · Serious about forever',
    bio:
    'Lagos-born, London-based. I love colour, dancing, and calling my grandmother. Looking for someone who wants marriage and still likes to have fun.',
    interests: ['Dancing', 'Colour & Design', 'Afrobeats', 'Family Calls', 'Brunch'],
    aboutDetails: {
      'Intention': 'Marriage within 2 years',
      'Genotype': 'AA',
      'Profession': 'Product Manager',
      'Family values': 'Family across two countries · Wants children',
      'Languages': 'English, Igbo',
      'Lifestyle': 'Playful, organised, ambitious',
    },
    prompts: [
      DatingPrompt(
        question: 'Two truths about me',
        answer: 'I am always early, and I always bring food.',
      ),
    ],
    photos: [
      UserPhoto(
        url: '${_ux}1618085222100-93f0eecad0aa$_uq',
        caption: '01 · Red on white',
        fallbackGradient: [
          Color(0xFFF1E4DC),
          Color(0xFFC9705F),
          Color(0xFF5A241C),
        ],
      ),
      UserPhoto(
        url: '${_ux}1614174485351-42f21678b998$_uq',
        caption: '02 · Tulips on the table',
        fallbackGradient: [
          Color(0xFFF2D3B3),
          Color(0xFFC98247),
          Color(0xFF4F2F17),
        ],
      ),
    ],
    accentGradient: [Color(0xFFF1E4DC), Color(0xFFC9705F), Color(0xFF5A241C)],
  ),
];

/// People who are not in today's deck. They fill Discover, Liked You and Chats.
const List<DatingProfileData> _discoverProfiles = [
  DatingProfileData(
    id: 'esther_30',
    name: 'Esther',
    age: 30,
    locationBadge: 'Accra · GH',
    genotype: 'AA Genotype',
    marriageTimeline: 'MARRY WITHIN 1–2 YEARS',
    compatibilityPercent: 94,
    likesYou: true,
    headline: 'Teacher · Gentle · Loves order and laughter',
    bio:
    'Primary school teacher who believes a home should be peaceful and full of jokes. Ready for marriage with the right person.',
    interests: ['Teaching', 'Choir', 'Home Cooking', 'Beach Days', 'Reading'],
    aboutDetails: {
      'Intention': 'Marriage within 1–2 years',
      'Genotype': 'AA',
      'Profession': 'Primary School Teacher',
      'Family values': 'Close to both parents · Wants children',
      'Languages': 'English, Twi',
      'Lifestyle': 'Gentle, organised, funny',
    },
    prompts: [
      DatingPrompt(
        question: 'A small thing I love',
        answer: 'Someone saving me the last piece of plantain.',
      ),
    ],
    photos: [
      UserPhoto(
        url: '${_ux}1767396857204-3b077ff8db1f$_uq',
        caption: '01 · By the white wall',
        fallbackGradient: [
          Color(0xFFF0ECE4),
          Color(0xFFB9A98F),
          Color(0xFF51463A),
        ],
      ),
      UserPhoto(
        url: '${_ux}1781460877110-6988cbaf0eb0$_uq',
        caption: '02 · Sunlit morning tea',
        fallbackGradient: [
          Color(0xFFEBD3AE),
          Color(0xFFB18650),
          Color(0xFF4A331B),
        ],
      ),
    ],
    accentGradient: [Color(0xFFF0ECE4), Color(0xFFB9A98F), Color(0xFF51463A)],
  ),
  DatingProfileData(
    id: 'ngozi_32',
    name: 'Ngozi',
    age: 32,
    locationBadge: 'Enugu · NG',
    genotype: 'AA Genotype',
    marriageTimeline: 'MARRY WITHIN 1 YEAR',
    compatibilityPercent: 89,
    likesYou: true,
    headline: 'Easy-going · Entrepreneur · Ready now',
    bio:
    'I run a small food business and I am done with guessing games. If you are ready for marriage and family, let us talk properly.',
    interests: ['Business', 'Food', 'Faith', 'Natural Hair', 'Road Trips'],
    aboutDetails: {
      'Intention': 'Marriage within 1 year',
      'Genotype': 'AA',
      'Profession': 'Food Entrepreneur',
      'Family values': 'Family-oriented · Wants children',
      'Languages': 'English, Igbo',
      'Lifestyle': 'Easy-going, hardworking',
    },
    prompts: [
      DatingPrompt(
        question: 'Let us skip small talk and discuss',
        answer: 'What the first year of marriage should look like.',
      ),
    ],
    photos: [
      UserPhoto(
        url: '${_ux}1662850886700-4ec19bd30d11$_uq',
        caption: '01 · Lunch table smile',
        fallbackGradient: [
          Color(0xFFD9E2C3),
          Color(0xFF7F9A5B),
          Color(0xFF2F3D20),
        ],
      ),
      UserPhoto(
        url: '${_ux}1466637574441-749b8f19452f$_uq',
        caption: '02 · Market haul',
        fallbackGradient: [
          Color(0xFFDCE3C8),
          Color(0xFF83924F),
          Color(0xFF2E361B),
        ],
      ),
    ],
    accentGradient: [Color(0xFFD9E2C3), Color(0xFF7F9A5B), Color(0xFF2F3D20)],
  ),
  DatingProfileData(
    id: 'halima_29',
    name: 'Halima',
    age: 29,
    locationBadge: 'Kano · NG',
    genotype: 'AA Genotype',
    marriageTimeline: 'MARRY WITHIN 1 YEAR',
    compatibilityPercent: 86,
    likesYou: true,
    photoTone: PhotoTone.dark,
    headline: 'Graceful · Principled · Family involved early',
    bio:
    'Pharmacist, first daughter, and a planner. I value respect, privacy, and involving family early in the process.',
    interests: ['Family', 'Faith', 'Poetry', 'Perfume', 'Travel'],
    aboutDetails: {
      'Intention': 'Marriage within 1 year',
      'Genotype': 'AA',
      'Profession': 'Pharmacist',
      'Family values': 'Families meet early · Wants children',
      'Languages': 'English, Hausa',
      'Lifestyle': 'Graceful, private, organised',
    },
    prompts: [
      DatingPrompt(
        question: 'Respect looks like',
        answer: 'Speaking well of me when I am not in the room.',
      ),
    ],
    photos: [
      UserPhoto(
        url: '${_ux}1523824921871-d6f1a15151f1$_uq',
        caption: '01 · Red wall portrait',
        fallbackGradient: [
          Color(0xFF7A1F28),
          Color(0xFF3B0E14),
          Color(0xFF120406),
        ],
      ),
    ],
    accentGradient: [Color(0xFF7A1F28), Color(0xFF3B0E14), Color(0xFF120406)],
  ),
  DatingProfileData(
    id: 'thandi_33',
    name: 'Thandi',
    age: 33,
    locationBadge: 'Durban · SA',
    genotype: 'AA Genotype',
    marriageTimeline: 'MARRY WITHIN 2 YEARS',
    compatibilityPercent: 84,
    likesYou: true,
    isVerified: false,
    headline: 'Ocean person · Calm · Knows herself',
    bio:
    'Physiotherapist by the sea. I have done the inner work and I am looking for a partner who has done his.',
    interests: ['Ocean Swims', 'Wellness', 'Art', 'Family', 'Hiking'],
    aboutDetails: {
      'Intention': 'Marriage within 2 years',
      'Genotype': 'AA',
      'Profession': 'Physiotherapist',
      'Family values': 'Values peace at home · Open to children',
      'Languages': 'English, Zulu',
      'Lifestyle': 'Calm, active, self-aware',
    },
    prompts: [
      DatingPrompt(
        question: 'Peace to me is',
        answer: 'A clean kitchen, an early night, and no unfinished arguments.',
      ),
    ],
    photos: [
      UserPhoto(
        url: '${_ux}1527203561188-dae1bc1a417f$_uq',
        caption: '01 · Profile on tan',
        fallbackGradient: [
          Color(0xFFE0BE95),
          Color(0xFFA87C51),
          Color(0xFF442E1B),
        ],
      ),
    ],
    accentGradient: [Color(0xFFE0BE95), Color(0xFFA87C51), Color(0xFF442E1B)],
  ),
];

/// Placeholder for the signed-in user. Swap for real account data.
const DatingProfileData _signedInUser = DatingProfileData(
  id: 'me',
  name: 'Daniel',
  age: 34,
  locationBadge: 'Lagos · NG',
  genotype: 'AA Genotype',
  marriageTimeline: 'MARRY WITHIN 2 YEARS',
  compatibilityPercent: 100,
  likesYou: false,
  headline: 'Steady · Faith-led · Ready to build a home',
  bio:
  'Civil engineer who enjoys Sunday football, good suya, and long talks. Looking for a wife and a best friend, in that order or the other.',
  interests: ['Football', 'Faith', 'Family', 'Suya Spots', 'Road Trips'],
  aboutDetails: {
    'Intention': 'Marriage within 2 years',
    'Genotype': 'AA',
    'Profession': 'Civil Engineer',
    'Family values': 'Second of five · Wants children',
    'Languages': 'English, Yoruba',
    'Lifestyle': 'Steady, active, prayerful',
  },
  prompts: [
    DatingPrompt(
      question: 'What I bring to a marriage',
      answer: 'Patience, a plan, and very good breakfast.',
    ),
  ],
  photos: [
    UserPhoto(
      url: '${_ux}1522529599102-193c0d76b5b6$_uq',
      caption: '01 · Daylight',
      fallbackGradient: [
        Color(0xFFD8C2A4),
        Color(0xFF8A6A4A),
        Color(0xFF2F2217),
      ],
    ),
    UserPhoto(
      url: '${_ux}1444723121867-7a241cacace9$_uq',
      caption: '02 · Skyline at night',
      fallbackGradient: [
        Color(0xFF27344A),
        Color(0xFF131B29),
        Color(0xFF06090E),
      ],
    ),
  ],
  accentGradient: [Color(0xFFD8C2A4), Color(0xFF8A6A4A), Color(0xFF2F2217)],
);

/// Today's six introductions, in order.
final List<DatingProfileData> _deckProfiles = [
  _initialProfiles[0], // Cindy
  _extraDeckProfiles[0], // Zuri
  _initialProfiles[1], // Semanta
  _initialProfiles[2], // Amina
  _extraDeckProfiles[1], // Naledi
  _extraDeckProfiles[2], // Temi
];

/// The introduction the deck opens on, as in the design (3 of 6).
const int _deckStart = 2;

List<DatingProfileData> _deckFromStart() => [
  ..._deckProfiles.skip(_deckStart),
  ..._deckProfiles.take(_deckStart),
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
    this.frontRadius = 25.0,

    this.horizontalPadding = 15.0,
    this.topGap = 3.0,
    this.bottomBarHeight = 32.0,

    this.secondWidthFactor = 0.854,
    this.secondTopOffset = -18.6,
    this.secondSlant = 0.061,
    this.secondDim = 0.44,
    this.secondRadius = 25.0,

    this.thirdWidthFactor = 0.685,
    this.thirdTopOffset = -35.7,
    this.thirdSlant = -0.0105,
    this.thirdDim = 0.70,
    this.thirdRadius = 25.0,
  });

  void reset() {
    frontFillRemaining = true;
    frontWidthFactor = 1.0;
    frontHeightFactor = 1.0;
    frontVerticalOffset = 0.0;
    frontRadius = 25.0;

    horizontalPadding = 15.0;
    topGap = 3.0;
    bottomBarHeight = 32.0;

    secondWidthFactor = 0.854;
    secondTopOffset = -18.6;
    secondSlant = 0.061;
    secondDim = 0.44;
    secondRadius = 25.0;

    thirdWidthFactor = 0.685;
    thirdTopOffset = -35.7;
    thirdSlant = -0.0105;
    thirdDim = 0.70;
    thirdRadius = 25.0;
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

// ---------------------------------------------------------------------------
// Photo loading
// ---------------------------------------------------------------------------

class _HeldPhoto {
  final ImageStream stream;
  final ImageStreamListener listener;
  bool loaded = false;
  _HeldPhoto(this.stream, this.listener);

  void release() => stream.removeListener(listener);
}

/// Downloads and decodes photos before they are needed, then keeps them in
/// memory so a card can paint its photo on its very first frame.
///
/// Every screen asks for a photo through [providerFor], so there is exactly one
/// cached version of each photo. Requesting the same photo at several decode
/// sizes would create separate downloads and cause a visible swap.
class PhotoPreloader {
  PhotoPreloader._();
  static final PhotoPreloader instance = PhotoPreloader._();

  static const int _maxParallel = 4;
  static const int _maxHeld = 16;
  static const int _maxAttempts = 5;

  // Insertion-ordered: the first entry is the least recently requested.
  final Map<String, _HeldPhoto> _held = {};
  final List<String> _queue = [];
  final Map<String, ValueNotifier<int>> _revisions = {};
  final Set<String> _waitingToRetry = {};
  final Set<String> _failedBefore = {};
  int _active = 0;

  static ImageProvider<Object> providerFor(String url) => NetworkImage(url);

  /// Goes up by one when a photo that failed earlier has now loaded.
  ValueNotifier<int> revisionOf(String url) =>
      _revisions.putIfAbsent(url, () => ValueNotifier<int>(0));

  /// Loads [urls] in order. [urgent] photos go ahead of everything queued.
  void warm(Iterable<String> urls, {bool urgent = false}) {
    final wanted = <String>[];
    for (final url in urls) {
      if (url.isEmpty || wanted.contains(url)) continue;
      final held = _held.remove(url);
      if (held != null) {
        _held[url] = held; // Mark as recently used.
        continue;
      }
      if (_waitingToRetry.contains(url)) continue;
      if (_queue.contains(url)) {
        if (!urgent) continue;
        _queue.remove(url);
      }
      wanted.add(url);
    }
    if (urgent) {
      _queue.insertAll(0, wanted);
    } else {
      _queue.addAll(wanted);
    }
    _pump();
  }

  void _pump() {
    while (_active < _maxParallel && _queue.isNotEmpty) {
      _load(_queue.removeAt(0), attempt: 1);
    }
  }

  void _load(String url, {required int attempt}) {
    if (_held.containsKey(url)) return;
    _active++;
    var settled = false;
    void settle() {
      if (settled) return;
      settled = true;
      _active--;
      scheduleMicrotask(_pump);
    }

    final stream = providerFor(url).resolve(ImageConfiguration.empty);
    late final ImageStreamListener listener;
    listener = ImageStreamListener(
          (info, _) {
        info.dispose(); // The stream keeps its own copy while we listen.
        _held[url]?.loaded = true;
        if (_failedBefore.remove(url)) revisionOf(url).value++;
        settle();
      },
      onError: (_, __) {
        _failedBefore.add(url);
        _held.remove(url);
        stream.removeListener(listener);
        settle();
        if (attempt < _maxAttempts) {
          _waitingToRetry.add(url);
          Timer(Duration(seconds: attempt * 2), () {
            _waitingToRetry.remove(url);
            _load(url, attempt: attempt + 1);
          });
        }
      },
    );
    _held[url] = _HeldPhoto(stream, listener);
    stream.addListener(listener);

    // Let go of the photos that have gone longest without being asked for.
    // Photos that are still downloading are left alone.
    final spare = _held.length - _maxHeld;
    if (spare > 0) {
      final oldest = _held.keys
          .where((key) => _held[key]!.loaded)
          .take(spare)
          .toList();
      for (final key in oldest) {
        _held.remove(key)!.release();
      }
    }
  }
}

// ---------------------------------------------------------------------------
// App state shared by the four tabs
// ---------------------------------------------------------------------------

class ChatMessage {
  final String text;
  final bool fromMe;
  final DateTime sentAt;

  const ChatMessage({
    required this.text,
    required this.fromMe,
    required this.sentAt,
  });
}

class ChatThread {
  final DatingProfileData profile;
  final DateTime matchedAt;
  final List<ChatMessage> messages;
  int unread;

  ChatThread({
    required this.profile,
    required this.matchedAt,
    List<ChatMessage>? messages,
    this.unread = 0,
  }) : messages = messages ?? [];

  DateTime get lastActivity =>
      messages.isEmpty ? matchedAt : messages.last.sentAt;
}

/// The four bottom tabs, in the order they appear.
/// Change the order here and the bar and pages follow.
enum HomeTab {
  chats('Chats', Icons.chat_bubble_rounded),
  likedYou('Liked You', Icons.favorite_rounded),
  marriage('Marriage', Icons.auto_awesome_rounded),
  discover('Discover', Icons.explore_rounded);

  final String label;
  final IconData icon;
  const HomeTab(this.label, this.icon);
}

class SafeSpaceStore extends ChangeNotifier {
  SafeSpaceStore() {
    _seedChats();
  }

  final List<DatingProfileData> everyone = [
    ..._deckProfiles,
    ..._extraDeckProfiles.skip(3),
    ..._discoverProfiles,
  ];
  final DeckStyleConfig deckStyle = DeckStyleConfig();
  final List<ChatThread> threads = [];

  /// Everyone the user has chosen, matches included, in the order chosen.
  final Set<String> _likedIds = {};
  final Set<String> _declinedIds = {};

  HomeTab tab = HomeTab.marriage;

  /// Which list the Liked You page shows: people who like you, or your picks.
  bool showPicks = false;

  /// Null shows bright and dark together.
  PhotoTone? deckTone;

  String myBio = _signedInUser.bio;
  String myTimeline = _signedInUser.marriageTimeline;
  bool showGenotype = true;
  bool matchAlerts = true;

  void _seedChats() {
    final now = DateTime.now();
    DateTime ago(Duration d) => now.subtract(d);
    DatingProfileData person(String id) =>
        everyone.firstWhere((p) => p.id == id);

    threads.addAll([
      ChatThread(
        profile: person('esther_30'),
        matchedAt: ago(const Duration(days: 3)),
        unread: 2,
        messages: [
          ChatMessage(
            text: 'Hi Esther, your note about plantain made me laugh.',
            fromMe: true,
            sentAt: ago(const Duration(hours: 5, minutes: 10)),
          ),
          ChatMessage(
            text: 'Haha, it is a serious test of character!',
            fromMe: false,
            sentAt: ago(const Duration(hours: 4, minutes: 52)),
          ),
          ChatMessage(
            text: 'What does a good weekend look like for you?',
            fromMe: true,
            sentAt: ago(const Duration(hours: 1, minutes: 20)),
          ),
          ChatMessage(
            text: 'Choir on Saturday, church and family lunch on Sunday.',
            fromMe: false,
            sentAt: ago(const Duration(minutes: 14)),
          ),
          ChatMessage(
            text: 'And you? Are you close to your family?',
            fromMe: false,
            sentAt: ago(const Duration(minutes: 12)),
          ),
        ],
      ),
      ChatThread(
        profile: person('halima_29'),
        matchedAt: ago(const Duration(days: 6)),
        messages: [
          ChatMessage(
            text: 'Thank you for being clear about your intentions.',
            fromMe: false,
            sentAt: ago(const Duration(days: 1, hours: 3)),
          ),
          ChatMessage(
            text: 'Of course. I would like to know your family’s process too.',
            fromMe: true,
            sentAt: ago(const Duration(days: 1, hours: 2)),
          ),
        ],
      ),
      ChatThread(
        profile: person('thandi_33'),
        matchedAt: ago(const Duration(hours: 20)),
      ),
    ]);

    // Someone you matched with is someone you chose, so they are picks too.
    final oldestFirst = [...threads]
      ..sort((a, b) => a.matchedAt.compareTo(b.matchedAt));
    _likedIds.addAll(oldestFirst.map((thread) => thread.profile.id));
  }

  // --- Lookups -------------------------------------------------------------

  ChatThread? threadWith(String id) {
    for (final thread in threads) {
      if (thread.profile.id == id) return thread;
    }
    return null;
  }

  bool isMatched(String id) => threadWith(id) != null;
  bool isLiked(String id) => _likedIds.contains(id);

  List<DatingProfileData> get likesYou => everyone
      .where(
        (p) => p.likesYou && !isLiked(p.id) && !_declinedIds.contains(p.id),
  )
      .toList();

  /// My picks: the people the user has chosen and liked, newest first.
  List<DatingProfileData> get picks => [
    for (final id in _likedIds.toList().reversed)
      everyone.firstWhere((p) => p.id == id),
  ];

  int get unreadMessages =>
      threads.fold(0, (total, thread) => total + thread.unread);

  List<DatingProfileData> get deckSource => deckTone == null
      ? _deckProfiles
      : _deckProfiles.where((p) => p.photoTone == deckTone).toList();

  /// The user's own profile as other people see it.
  DatingProfileData get me => DatingProfileData(
    id: _signedInUser.id,
    name: _signedInUser.name,
    age: _signedInUser.age,
    locationBadge: _signedInUser.locationBadge,
    genotype: showGenotype ? _signedInUser.genotype : '',
    marriageTimeline: myTimeline,
    compatibilityPercent: _signedInUser.compatibilityPercent,
    likesYou: false,
    isVerified: _signedInUser.isVerified,
    headline: _signedInUser.headline,
    bio: myBio,
    interests: _signedInUser.interests,
    aboutDetails: {
      for (final entry in _signedInUser.aboutDetails.entries)
        if (entry.key == 'Intention')
          entry.key: _sentenceCase(myTimeline)
        else if (entry.key != 'Genotype' || showGenotype)
          entry.key: entry.value,
    },
    prompts: _signedInUser.prompts,
    photos: _signedInUser.photos,
    accentGradient: _signedInUser.accentGradient,
  );

  static String _sentenceCase(String text) =>
      text.isEmpty ? text : text[0] + text.substring(1).toLowerCase();

  // --- Changes -------------------------------------------------------------

  void goTo(HomeTab next) {
    if (tab == next) return;
    tab = next;
    notifyListeners();
  }

  /// Opens the Liked You page on the user's picks or on their admirers.
  void openLikes({required bool picks}) {
    showPicks = picks;
    tab = HomeTab.likedYou;
    notifyListeners();
  }

  /// Adds [profile] to the picks. Returns true when this creates a new match.
  bool like(DatingProfileData profile) {
    if (isLiked(profile.id)) return false;
    _declinedIds.remove(profile.id);
    _likedIds.add(profile.id);
    if (profile.likesYou) {
      threads.insert(
        0,
        ChatThread(profile: profile, matchedAt: DateTime.now()),
      );
    }
    notifyListeners();
    return profile.likesYou;
  }

  void withdrawLike(DatingProfileData profile) {
    if (isMatched(profile.id)) return;
    if (_likedIds.remove(profile.id)) notifyListeners();
  }

  void decline(DatingProfileData profile) {
    if (_declinedIds.add(profile.id)) notifyListeners();
  }

  void sendMessage(ChatThread thread, String text) {
    thread.messages.add(
      ChatMessage(text: text, fromMe: true, sentAt: DateTime.now()),
    );
    notifyListeners();
  }

  void markRead(ChatThread thread) {
    if (thread.unread == 0) return;
    thread.unread = 0;
    notifyListeners();
  }

  /// For small edits such as sliders, switches and profile text.
  void edit(VoidCallback change) {
    change();
    notifyListeners();
  }
}

class SafeSpaceScope extends InheritedNotifier<SafeSpaceStore> {
  const SafeSpaceScope({
    super.key,
    required SafeSpaceStore store,
    required super.child,
  }) : super(notifier: store);

  static SafeSpaceStore of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SafeSpaceScope>()!.notifier!;
}

/// Smart image helper: always uses the one shared, preloaded copy of a photo.
///
/// [layoutSize] fixes the size the photo is laid out at. The deck passes the
/// front card's size to every card, so a photo keeps the same scale and crop
/// while its card grows from the back of the stack to the front.
class SmartProfileImage extends StatelessWidget {
  final String url;
  final List<Color> fallbackGradient;
  final Size? layoutSize;
  final Alignment alignment;

  const SmartProfileImage({
    super.key,
    required this.url,
    required this.fallbackGradient,
    this.layoutSize,
    this.alignment = Alignment.topCenter,
  });

  @override
  Widget build(BuildContext context) {
    final size = layoutSize;
    Widget photo = const SizedBox.expand();

    if (url.isNotEmpty) {
      photo = ValueListenableBuilder<int>(
        valueListenable: PhotoPreloader.instance.revisionOf(url),
        builder: (context, revision, _) => Image(
          key: ValueKey(revision),
          image: PhotoPreloader.providerFor(url),
          fit: BoxFit.cover,
          alignment: alignment,
          width: double.infinity,
          height: double.infinity,
          gaplessPlayback: true,
          filterQuality: FilterQuality.medium,
          excludeFromSemantics: true,
          // Preloaded photos appear at once. Only a photo that is still
          // downloading fades in.
          frameBuilder: (_, child, frame, wasSynchronouslyLoaded) {
            if (wasSynchronouslyLoaded) return child;
            return AnimatedOpacity(
              opacity: frame == null ? 0 : 1,
              duration: const Duration(milliseconds: 180),
              child: child,
            );
          },
          errorBuilder: (_, __, ___) => Center(
            child: Icon(
              Icons.person_rounded,
              size: 28,
              color: Colors.white.withValues(alpha: 0.35),
            ),
          ),
        ),
      );
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: fallbackGradient,
        ),
      ),
      child: size == null
          ? photo
          : LayoutBuilder(
        builder: (context, constraints) {
          final w = math.max(size.width, constraints.maxWidth);
          final h = math.max(size.height, constraints.maxHeight);
          return OverflowBox(
            alignment: Alignment.topCenter,
            minWidth: w,
            maxWidth: w,
            minHeight: h,
            maxHeight: h,
            child: photo,
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shell: four tabs, one floating bottom bar
// ---------------------------------------------------------------------------

const Color _mint = Color(0xFF6DE5B5);
const Color _pink = Color(0xFFFF2255);
const Color _surface = Color(0xFF141416);

class SafeSpaceShell extends StatefulWidget {
  const SafeSpaceShell({super.key});

  @override
  State<SafeSpaceShell> createState() => _SafeSpaceShellState();
}

class _SafeSpaceShellState extends State<SafeSpaceShell> {
  /// Tabs are built the first time they are opened, then kept. This stops the
  /// other pages from competing with the deck for the network at launch.
  final Set<HomeTab> _opened = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // Queued behind the deck's own photos.
      PhotoPreloader.instance.warm(
        SafeSpaceScope.of(context).everyone.map((p) => p.photos.first.url),
      );
    });
  }

  Widget _pageFor(HomeTab tab) => switch (tab) {
    HomeTab.chats => const ChatsTab(),
    HomeTab.likedYou => const LikedYouTab(),
    HomeTab.marriage => const MatchDeckScreen(),
    HomeTab.discover => const DiscoverTab(),
  };

  @override
  Widget build(BuildContext context) {
    final store = SafeSpaceScope.of(context);
    _opened.add(store.tab);

    return PopScope(
      // Android back returns to the Marriage tab before leaving the app.
      canPop: store.tab == HomeTab.marriage,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) store.goTo(HomeTab.marriage);
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        // The home card runs down behind the tab icons. Other pages stop above.
        extendBody: true,
        body: SafeArea(
          bottom: false,
          child: IndexedStack(
            index: store.tab.index,
            sizing: StackFit.expand,
            clipBehavior: Clip.none,
            children: [
              for (final tab in HomeTab.values)
                if (!_opened.contains(tab))
                  const SizedBox.shrink()
                else if (tab == HomeTab.marriage)
                  _pageFor(tab)
                else
                  SafeArea(top: false, child: _pageFor(tab)),
            ],
          ),
        ),
        bottomNavigationBar: _BottomTabs(store: store),
      ),
    );
  }
}

/// Space from the centre line of the tab icons to the top of their touch area.
const double _tabReach = 24;

/// The icons at the bottom. They have no bar of their own: on the home page the
/// card ends on their centre line, melted away by the background blur.
class _BottomTabs extends StatelessWidget {
  final SafeSpaceStore store;
  const _BottomTabs({required this.store});

  @override
  Widget build(BuildContext context) {
    final inset = math.max(14.0, MediaQuery.paddingOf(context).bottom);
    final centreLine = inset + store.deckStyle.bottomBarHeight / 2;
    final onHome = store.tab == HomeTab.marriage;
    final onLikes = store.tab == HomeTab.likedYou;

    Widget item({
      required BrandShape shape,
      required String label,
      required bool selected,
      required VoidCallback onTap,
      int badge = 0,
    }) => _DockIconButton(
      shape: shape,
      label: label,
      selected: selected,
      // The home page stays clean, as in the design.
      badgeCount: onHome ? 0 : badge,
      centreLine: centreLine,
      overPhoto: onHome,
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
    );

    return SizedBox(
      height: centreLine + _tabReach,
      child: LayoutBuilder(
        builder: (_, constraints) {
          // Centres measured on the 393-wide design.
          const centres = [79.5, 140.5, 196.5, 259.3, 311.3];
          final items = [
            item(
              shape: starShape,
              label: 'Liked you',
              selected: onLikes && !store.showPicks,
              badge: store.likesYou.length,
              onTap: () => store.openLikes(picks: false),
            ),
            item(
              shape: gridSearchShape,
              label: 'Discover',
              selected: store.tab == HomeTab.discover,
              onTap: () => store.goTo(HomeTab.discover),
            ),
            item(
              shape: starShape,
              label: 'Marriage',
              selected: onHome,
              onTap: () => store.goTo(HomeTab.marriage),
            ),
            item(
              shape: gridSearchShape,
              label: 'My picks',
              selected: onLikes && store.showPicks,
              onTap: () => store.openLikes(picks: true),
            ),
            item(
              shape: chatShape,
              label: 'Chats',
              selected: store.tab == HomeTab.chats,
              badge: store.unreadMessages,
              onTap: () => store.goTo(HomeTab.chats),
            ),
          ];
          return Stack(
            children: [
              for (var i = 0; i < items.length; i++)
                Positioned(
                  left: centres[i] / 393 * constraints.maxWidth - 26,
                  width: 52,
                  top: 0,
                  bottom: 0,
                  child: items[i],
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Top bar shared by all pages. The photo on the left opens the profile, and
/// the bookmark on the right opens the user's picks.
class SafeSpaceTopBar extends StatelessWidget {
  static const double height = 38;

  final Widget title;
  final VoidCallback? onPicks;

  const SafeSpaceTopBar({super.key, required this.title, this.onPicks});

  @override
  Widget build(BuildContext context) {
    final store = SafeSpaceScope.of(context);

    return SizedBox(
      height: height,
      child: Stack(
        children: [
          Positioned.fill(
            left: 72,
            right: 72,
            child: Align(
              alignment: const Alignment(0, -0.3),
              child: title,
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 68,
            child: Semantics(
              button: true,
              label: 'My profile',
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const MyProfileScreen(),
                  ),
                ),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Container(
                    width: 30,
                    height: 30,
                    margin: const EdgeInsets.only(left: 20, top: 3),
                    padding: const EdgeInsets.all(1),
                    decoration: const BoxDecoration(
                      color: Color(0xFF333333),
                      shape: BoxShape.circle,
                    ),
                    child: _RoundPhoto(
                      photo: _signedInUser.photos.first,
                      size: 28,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: 68,
            child: _PicksBookmark(
              count: store.picks.length,
              onTap: onPicks ?? () => store.openLikes(picks: true),
            ),
          ),
        ],
      ),
    );
  }
}

/// Bookmark with a red count that sits over its top left corner.
class _PicksBookmark extends StatelessWidget {
  /// The count reads out of three, or out of the number chosen beyond that.
  static const int _places = 3;

  final int count;
  final VoidCallback onTap;
  const _PicksBookmark({required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'My picks, $count',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Positioned(
              right: 27,
              top: 15,
              child: CustomPaint(
                size: Size(15, 16),
                painter: _BookmarkPainter(),
              ),
            ),
            Positioned(
              right: 28.5,
              top: 5.5,
              child: Container(
                height: 17,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF2255),
                  // The black edge cuts the badge out of the bookmark.
                  border: Border.all(color: Colors.black, width: 1.5),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  '$count/${math.max(_places, count)}',
                  textScaler: TextScaler.noScaling,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookmarkPainter extends CustomPainter {
  const _BookmarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const corner = Radius.circular(2.5);
    canvas.drawPath(
      Path()
        ..moveTo(1.2, 14.4)
        ..lineTo(1.2, 3.5)
        ..arcToPoint(const Offset(3.7, 1), radius: corner)
        ..lineTo(11.3, 1)
        ..arcToPoint(const Offset(13.8, 3.5), radius: corner)
        ..lineTo(13.8, 14.4)
        ..lineTo(8.4, 11.6)
        ..quadraticBezierTo(7.5, 11.1, 6.6, 11.6)
        ..close(),
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_BookmarkPainter oldDelegate) => false;
}

/// Frosted glass: whatever is behind is blurred and tinted. [edge] adds the
/// fine bright rim that catches light at two opposite corners.
///
/// An [Opacity] around a backdrop blur switches the blur off, so glass fades
/// through [presence] instead. Set [blur] to 0 where the photo behind is already
/// blurred.
class _Glass extends StatelessWidget {
  final double radius;
  final Color tint;
  final double blur;
  final double edge;
  final double presence;
  final Widget child;

  const _Glass({
    required this.radius,
    required this.tint,
    this.blur = 10,
    this.edge = 0,
    this.presence = 1,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final sigma = blur * presence;
    final pane = ColoredBox(
      color: tint.withValues(alpha: tint.a * presence),
      child: presence < 1 ? Opacity(opacity: presence, child: child) : child,
    );
    final glass = ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: blur == 0
          ? pane
          : BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
        child: pane,
      ),
    );
    if (edge == 0) return glass;
    return CustomPaint(
      foregroundPainter: _GlassEdgePainter(
        radius: radius,
        strength: edge * presence,
      ),
      child: glass,
    );
  }
}

class _GlassEdgePainter extends CustomPainter {
  final double radius;
  final double strength;
  const _GlassEdgePainter({required this.radius, required this.strength});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(0.35);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(radius)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.7
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: strength),
            Colors.white.withValues(alpha: strength * 0.4),
            Colors.white.withValues(alpha: strength),
          ],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_GlassEdgePainter oldDelegate) =>
      oldDelegate.radius != radius || oldDelegate.strength != strength;
}

/// A scrolling tab page with a header that shrinks but never fully leaves.
///
/// Scrolling down slides the app bar and [collapsing] away while [sticky] moves
/// up and stays at the top. Scrolling up a little brings everything back.
class _CollapsingTabPage extends StatefulWidget {
  final String title;
  final Widget sticky;
  final double stickyHeight;
  final Widget? collapsing;
  final double collapsingHeight;
  final ScrollController controller;
  final Widget sliver;

  const _CollapsingTabPage({
    required this.title,
    required this.sticky,
    required this.stickyHeight,
    this.collapsing,
    this.collapsingHeight = 0,
    required this.controller,
    required this.sliver,
  });

  @override
  State<_CollapsingTabPage> createState() => _CollapsingTabPageState();
}

class _CollapsingTabPageState extends State<_CollapsingTabPage>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: widget.controller,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          floating: true,
          delegate: _StickyHeaderDelegate(
            tickers: this,
            title: widget.title,
            sticky: widget.sticky,
            stickyHeight: widget.stickyHeight,
            collapsing: widget.collapsing,
            collapsingHeight: widget.collapsingHeight,
          ),
        ),
        widget.sliver,
      ],
    );
  }
}

class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  static const double _barHeight = 50;

  final TickerProvider tickers;
  final String title;
  final Widget sticky;
  final double stickyHeight;
  final Widget? collapsing;
  final double collapsingHeight;

  const _StickyHeaderDelegate({
    required this.tickers,
    required this.title,
    required this.sticky,
    required this.stickyHeight,
    required this.collapsing,
    required this.collapsingHeight,
  });

  @override
  double get maxExtent => _barHeight + stickyHeight + collapsingHeight;

  @override
  double get minExtent => stickyHeight;

  @override
  TickerProvider get vsync => tickers;

  // Finishes a half-open header once the finger lifts.
  @override
  FloatingHeaderSnapConfiguration get snapConfiguration =>
      FloatingHeaderSnapConfiguration(
        curve: Curves.easeOutCubic,
        duration: const Duration(milliseconds: 240),
      );

  // Tapping the search box opens the whole header, so the filters are there.
  @override
  PersistentHeaderShowOnScreenConfiguration get showOnScreenConfiguration =>
      const PersistentHeaderShowOnScreenConfiguration(
        minShowOnScreenExtent: double.infinity,
      );

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    // 0 is fully open. 1 leaves only the sticky part.
    final t = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);
    final fade = (1 - t * 1.5).clamp(0.0, 1.0);

    return ClipRect(
      child: ColoredBox(
        color: Colors.black,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (collapsing != null)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: collapsingHeight,
                child: IgnorePointer(
                  ignoring: t > 0.5,
                  child: Opacity(opacity: fade, child: collapsing),
                ),
              ),
            Positioned(
              left: 0,
              right: 0,
              top: -_barHeight * t,
              height: _barHeight,
              child: IgnorePointer(
                ignoring: t > 0.5,
                child: Opacity(
                  opacity: fade,
                  child: SafeSpaceTopBar(title: _TabTitle(title)),
                ),
              ),
            ),
            // Painted last, so the filters slide away behind it.
            Positioned(
              left: 0,
              right: 0,
              top: _barHeight * (1 - t),
              height: stickyHeight,
              child: ColoredBox(color: Colors.black, child: sticky),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_StickyHeaderDelegate oldDelegate) => true;
}

/// Shows a changed list from its first person.
void _backToTop(ScrollController controller) {
  if (controller.hasClients) controller.jumpTo(0);
}

class _TabTitle extends StatelessWidget {
  final String text;
  const _TabTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      style: const TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        letterSpacing: -0.2,
      ),
    );
  }
}

class _RoundPhoto extends StatelessWidget {
  final UserPhoto photo;
  final double size;
  const _RoundPhoto({required this.photo, required this.size});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: SmartProfileImage(
          url: photo.url,
          fallbackGradient: photo.fallbackGradient,
          // Brings the face to the middle of the circle.
          alignment: const Alignment(0, -0.6),
        ),
      ),
    );
  }
}

class _VerifiedBadge extends StatelessWidget {
  final double size;
  const _VerifiedBadge({this.size = 16});

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size * 0.6,
            height: size * 0.6,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          Icon(
            Icons.verified_rounded,
            size: size,
            color: const Color(0xFF1ABCFE),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 34, color: Colors.white.withValues(alpha: 0.45)),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: Colors.white.withValues(alpha: 0.65),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// How long the profile page takes to close. A deck swipe that follows a tap on
/// Like or Pass waits for this so the card is back in place before it moves.
const Duration _profileCloseTime = Duration(milliseconds: 320);

/// Opens the full profile with its photo flying up from [heroTag].
void openProfile(
    BuildContext context,
    DatingProfileData profile, {
      Object? heroTag,
      double cardRadius = 36,
      VoidCallback? onLike,
      VoidCallback? onPass,
    }) {
  PhotoPreloader.instance.warm(
    profile.photos.map((photo) => photo.url),
    urgent: true,
  );
  Navigator.of(context).push(
    PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 380),
      reverseTransitionDuration: _profileCloseTime,
      pageBuilder: (_, animation, __) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: UserProfileDetailScreen(
            profile: profile,
            heroTag: heroTag,
            cardRadius: cardRadius,
            onLike: onLike,
            onPass: onPass,
          ),
        );
      },
    ),
  );
}

void openChat(NavigatorState navigator, ChatThread thread) {
  navigator.push(
    MaterialPageRoute<void>(builder: (_) => ChatThreadScreen(thread: thread)),
  );
}

/// Adds [profile] to the picks and tells the user what happened.
void likeAndAnnounce(BuildContext context, DatingProfileData profile) {
  final store = SafeSpaceScope.of(context);
  if (store.isLiked(profile.id)) return;
  final matched = store.like(profile);
  announceLike(context, profile, matched: matched);
}

void announceLike(
    BuildContext context,
    DatingProfileData profile, {
      required bool matched,
      bool confirmPick = true,
    }) {
  final store = SafeSpaceScope.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final navigator = Navigator.of(context);
  if (matched) {
    final thread = store.threadWith(profile.id);
    if (!store.matchAlerts || thread == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        _notice(
          'It’s a match with ${profile.name}',
          action: SnackBarAction(
            label: 'Say hello',
            textColor: _mint,
            onPressed: () => openChat(navigator, thread),
          ),
        ),
      );
  } else if (confirmPick) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(_notice('${profile.name} is in your picks'));
  }
}

SnackBar _notice(String text, {SnackBarAction? action}) => SnackBar(
  content: Text(text, style: const TextStyle(color: Colors.white)),
  action: action,
  // Without this, a SnackBar that has an action stays until it is dismissed.
  persist: false,
  behavior: SnackBarBehavior.floating,
  backgroundColor: const Color(0xFF262628),
  duration: const Duration(milliseconds: 2400),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
);

/// Where one card sits in the stack, and how it looks there.
class _DeckPose {
  final double width;
  final double top;
  final double slant;
  final double dim;
  final double radius;

  /// 1 shows the name, badges and buttons. 0 shows the photo only.
  final double details;

  const _DeckPose({
    required this.width,
    required this.top,
    required this.slant,
    required this.dim,
    required this.radius,
    this.details = 0,
  });

  static double _mix(double a, double b, double t) => a + (b - a) * t;

  static _DeckPose lerp(_DeckPose a, _DeckPose b, double t) => _DeckPose(
    width: _mix(a.width, b.width, t),
    top: _mix(a.top, b.top, t),
    slant: _mix(a.slant, b.slant, t),
    dim: _mix(a.dim, b.dim, t),
    radius: math.max(0.0, _mix(a.radius, b.radius, t)),
    details: _mix(a.details, b.details, t),
  );

  /// Highest point this card reaches once its slant lifts one top corner.
  double get highestPoint => top - (width / 2) * math.sin(slant.abs());
}

class MatchDeckScreen extends StatefulWidget {
  const MatchDeckScreen({super.key});

  @override
  State<MatchDeckScreen> createState() => _MatchDeckScreenState();
}

class _MatchDeckScreenState extends State<MatchDeckScreen>
    with SingleTickerProviderStateMixin {
  late SafeSpaceStore _store;
  List<DatingProfileData> _profiles = [];
  PhotoTone? _loadedTone;
  DeckStyleConfig get _cfg => _store.deckStyle;

  Offset _dragOffset = Offset.zero;
  late AnimationController _animController;
  Animation<Offset>? _slideAnimation;
  Animation<double>? _progressAnimation;
  bool _isAnimatingOut = false;

  double _swipeProgress = 0.0;

  /// Distance from the bottom of the screen to the line where the card ends.
  double _centreLine = 0;

  @override
  void initState() {
    super.initState();
    _animController =
    AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    )..addListener(() {
      if (_slideAnimation != null) {
        setState(() {
          _dragOffset = _slideAnimation!.value;
          _swipeProgress =
              _progressAnimation?.value ??
                  (_dragOffset.dx / 160).clamp(-1.0, 1.0);
        });
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _store = SafeSpaceScope.of(context);
    if (_profiles.isEmpty || _loadedTone != _store.deckTone) {
      _loadedTone = _store.deckTone;
      _profiles = _store.deckTone == null
          ? _deckFromStart()
          : List.of(_store.deckSource);
      _warmUpcomingPhotos();
    }
  }

  /// Keeps the next cards ready well before they reach the front.
  void _warmUpcomingPhotos() {
    final preloader = PhotoPreloader.instance;
    final leads = _profiles
        .where((p) => p.photos.isNotEmpty)
        .map((p) => p.photos.first.url)
        .toList();

    // First the cards on screen and the ones right behind them, then the rest
    // of the deck, then the other photos of the next two people.
    preloader.warm(leads.take(5), urgent: true);
    preloader.warm(leads.skip(5));
    preloader.warm([
      for (final profile in _profiles.take(2))
        for (final photo in profile.photos.skip(1)) photo.url,
    ]);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _onPanStart(DragStartDetails details) {
    // Catch a card that is still springing back.
    if (!_isAnimatingOut) _animController.stop();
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
    _progressAnimation = null;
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
    final swiped = _profiles.first;

    // Choose the person now, so the card already shows it as it leaves. The
    // card stays in the deck and carries that mark when it comes round again.
    final isNewPick = isLike && !_store.isLiked(swiped.id);
    final matched = isNewPick && _store.like(swiped);

    // The stack behind moves up over the whole swipe instead of jumping
    // forward as soon as the front card starts to leave.
    final startProgress = isLike
        ? math.max(0.0, _swipeProgress)
        : math.min(0.0, _swipeProgress);
    final startOffset = _dragOffset;

    _animController.stop();
    _slideAnimation = null;
    _animController.value = 0;
    _progressAnimation = Tween<double>(
      begin: startProgress,
      end: isLike ? 1.0 : -1.0,
    ).chain(CurveTween(curve: Curves.easeOutCubic)).animate(_animController);
    _slideAnimation = Tween<Offset>(
      begin: startOffset,
      end: Offset(targetX, startOffset.dy + 28),
    ).chain(CurveTween(curve: Curves.easeOutCubic)).animate(_animController);

    await _animController.forward();

    if (!mounted) return;
    setState(() {
      // The photo tone may have been changed while the card was leaving.
      if (_profiles.isNotEmpty && _profiles.first.id == swiped.id) {
        _profiles.add(_profiles.removeAt(0));
      }
      _dragOffset = Offset.zero;
      _swipeProgress = 0.0;
      _slideAnimation = null;
      _progressAnimation = null;
      _isAnimatingOut = false;
    });
    _warmUpcomingPhotos();
    if (isNewPick) {
      announceLike(context, swiped, matched: matched, confirmPick: false);
    }
  }

  void _openProfileDetail(DatingProfileData profile) {
    Future<void> decide({required bool isLike}) async {
      Navigator.of(context).pop();
      final isFront = _profiles.isNotEmpty && _profiles.first.id == profile.id;
      if (!isFront) {
        if (isLike) likeAndAnnounce(context, profile);
        return;
      }
      // Let the photo land back on its card before the card flies away.
      await Future<void>.delayed(
        _profileCloseTime + const Duration(milliseconds: 40),
      );
      if (mounted && _profiles.isNotEmpty && _profiles.first.id == profile.id) {
        _triggerSwipe(isLike: isLike);
      }
    }

    openProfile(
      context,
      profile,
      cardRadius: _cfg.frontRadius,
      onLike: () => decide(isLike: true),
      onPass: () => decide(isLike: false),
    );
  }

  void _openPicks() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: _surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => _PicksSheet(
        onOpen: (profile) {
          Navigator.of(sheetContext).pop();
          _openProfileDetail(profile);
        },
        onMessage: (thread) {
          Navigator.of(sheetContext).pop();
          openChat(Navigator.of(context), thread);
        },
      ),
    );
  }

  /// The resting places in the stack: front, second, third, and one hidden
  /// place behind the third where the next card waits.
  List<_DeckPose> _restingPoses({
    required double deckW,
    required double frontW,
    required double frontTop,
  }) {
    double fit(double width) => width.clamp(120.0, math.max(120.0, deckW));

    _DeckPose third(double dim) => _DeckPose(
      width: fit(deckW * _cfg.thirdWidthFactor),
      top: frontTop + _cfg.thirdTopOffset,
      slant: _cfg.thirdSlant,
      dim: dim,
      radius: _cfg.thirdRadius,
    );

    return [
      _DeckPose(
        width: frontW,
        top: frontTop,
        slant: 0,
        dim: 0,
        radius: _cfg.frontRadius,
        details: 1,
      ),
      _DeckPose(
        width: fit(deckW * _cfg.secondWidthFactor),
        top: frontTop + _cfg.secondTopOffset,
        slant: _cfg.secondSlant,
        dim: _cfg.secondDim,
        radius: _cfg.secondRadius,
      ),
      third(_cfg.thirdDim),
      third(1),
    ];
  }

  /// Space the slanted cards behind need above the front card, at rest and at
  /// every point of a swipe. The deck starts this far down so the stack never
  /// covers the app bar by itself, whatever the Deck Controls are set to.
  double _spaceAboveFrontCard(double deckW, double frontW) {
    final poses = _restingPoses(deckW: deckW, frontW: frontW, frontTop: 0);
    var highest = 0.0;
    for (var i = 1; i < poses.length; i++) {
      for (var step = 0; step <= 10; step++) {
        final pose = _DeckPose.lerp(poses[i], poses[i - 1], step / 10);
        highest = math.min(highest, pose.highestPoint);
      }
    }
    return -highest;
  }

  Widget _buildDeck(BoxConstraints constraints, double centreLine) {
    final sidePadding = math.max(0.0, _cfg.horizontalPadding);
    final deckW = math.max(180.0, constraints.maxWidth - sidePadding * 2);
    final frontW = _cfg.frontFillRemaining
        ? deckW
        : (deckW * _cfg.frontWidthFactor).clamp(160.0, deckW);

    final stackSpace = _spaceAboveFrontCard(deckW, frontW);
    final topGap = math.max(0.0, _cfg.topGap);
    final availCardH = math.max(
      200.0,
      constraints.maxHeight -
          centreLine -
          topGap -
          stackSpace -
          math.max(0.0, _cfg.frontVerticalOffset),
    );
    final frontH = _cfg.frontFillRemaining
        ? availCardH
        : (availCardH * _cfg.frontHeightFactor).clamp(180.0, availCardH);
    final frontTop = math.max(
      stackSpace,
      topGap +
          stackSpace +
          _cfg.frontVerticalOffset +
          (availCardH - frontH) / 2,
    );

    final poses = _restingPoses(
      deckW: deckW,
      frontW: frontW,
      frontTop: frontTop,
    );
    final absProgress = _swipeProgress.abs().clamp(0.0, 1.0);
    final visibleCount = math.min(poses.length, _profiles.length);
    final frontSize = Size(frontW, frontH);

    // Nothing here is clipped. The deck is painted after the app bar, so a card
    // that is dragged or tilted upwards passes in front of it, never under it.
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: sidePadding),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          // The slanted cards may lean past the front card only above it.
          Positioned.fill(
            key: const ValueKey('cards'),
            child: _LeanClip(
              openAbove: frontTop + _cfg.frontRadius,
              cardWidth: frontW,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  for (var idx = visibleCount - 1; idx >= 1; idx--)
                    _buildCard(
                      profile: _profiles[idx],
                      isFront: false,
                      pose: _DeckPose.lerp(
                        poses[idx],
                        poses[idx - 1],
                        absProgress,
                      ),
                      frontSize: frontSize,
                    ),
                ],
              ),
            ),
          ),
          if (visibleCount > 0)
            _buildCard(
              profile: _profiles.first,
              isFront: true,
              pose: poses[0],
              frontSize: frontSize,
            ),
        ],
      ),
    );
  }

  /// Every card in the stack is built from the same widgets, so a card keeps
  /// its loaded photo when it moves from the back of the stack to the front.
  Widget _buildCard({
    required DatingProfileData profile,
    required bool isFront,
    required _DeckPose pose,
    required Size frontSize,
  }) {
    final swipe = isFront ? _swipeProgress : 0.0;
    final angle = isFront
        ? (_dragOffset.dx / 900).clamp(-0.22, 0.22)
        : pose.slant;

    return Positioned(
      // A global key lets a card keep its photo when it moves to the front.
      key: GlobalObjectKey(profile),
      top: pose.top,
      width: pose.width,
      height: frontSize.height,
      child: IgnorePointer(
        ignoring: !isFront || _isAnimatingOut,
        child: GestureDetector(
          onPanStart: _onPanStart,
          onPanUpdate: _onPanUpdate,
          onPanEnd: _onPanEnd,
          onTap: () => _openProfileDetail(profile),
          child: Transform.translate(
            offset: isFront ? _dragOffset : Offset.zero,
            child: Transform.rotate(
              angle: angle,
              alignment: isFront ? Alignment.center : Alignment.topCenter,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(pose.radius),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.34),
                      blurRadius: 20,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(pose.radius),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Hero(
                        tag: profile.id,
                        flightShuttleBuilder: isFront ? _flyingCard : null,
                        child: Material(
                          color: Colors.transparent,
                          child: SafeSpaceProfileCard(
                            profile: profile,
                            borderRadius: pose.radius,
                            // The next card gets its words while the front one
                            // still covers them, so nothing pops in.
                            showDetails: pose.details > 0.12,
                            photoSize: frontSize,
                          ),
                        ),
                      ),
                      if (pose.dim > 0.001)
                        IgnorePointer(
                          child: ColoredBox(
                            color: Colors.black.withValues(
                              alpha: pose.dim.clamp(0.0, 1.0),
                            ),
                          ),
                        ),
                      if (swipe > 0.12)
                        _SwipeStampBadge(
                          label: 'LIKE',
                          color: const Color(0xFF6DE5B5),
                          opacity: swipe,
                        ),
                      if (swipe < -0.12)
                        _SwipeStampBadge(
                          label: 'PASS',
                          color: const Color(0xFFFF4D67),
                          opacity: -swipe,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  _FooterFacts _factsOf(DatingProfileData profile) => _FooterFacts(
    name: profile.name,
    position: _positionOf(profile),
    likesYou: profile.likesYou,
    isPick: _store.isLiked(profile.id),
    isMatch: _store.isMatched(profile.id),
  );

  /// The fixed bottom of the page. [still] is the copy that fades with a card
  /// while it opens into the profile.
  Widget _footer(double centreLine, {double presence = 1, bool still = false}) {
    final progress = still ? 0.0 : _swipeProgress.abs().clamp(0.0, 1.0);
    final current = _factsOf(_profiles.first);

    return _DeckFooter(
      current: current,
      next: _profiles.length > 1 ? _factsOf(_profiles[1]) : current,
      // Small movements change nothing. Letting go early runs it backwards.
      change: Curves.easeInOut.transform(
        ((progress - 0.2) / 0.7).clamp(0.0, 1.0),
      ),
      total: _store.deckSource.length,
      // Swells on the way to a like and is back to rest when the next card is.
      pulse: still ? 0 : math.sin(math.pi * _swipeProgress.clamp(0.0, 1.0)),
      sidePadding: math.max(0.0, _cfg.horizontalPadding),
      centreLine: centreLine,
      presence: presence,
      picks: _store.picks,
      onLike: () => _triggerSwipe(isLike: true),
      onOpenPicks: _openPicks,
      onPanStart: _onPanStart,
      onPanUpdate: _onPanUpdate,
      onPanEnd: _onPanEnd,
    );
  }

  /// The card on its way to or from the full profile. The bottom of the page
  /// fades with it, so the blur does not switch off when the card is tapped.
  Widget _flyingCard(
      BuildContext flightContext,
      Animation<double> animation,
      HeroFlightDirection direction,
      BuildContext fromHeroContext,
      BuildContext toHeroContext,
      ) {
    final card = (toHeroContext.widget as Hero).child;
    final sidePadding = math.max(0.0, _cfg.horizontalPadding);

    return Material(
      type: MaterialType.transparency,
      child: AnimatedBuilder(
        animation: animation,
        child: card,
        builder: (_, child) {
          final presence = (1 - animation.value * 2).clamp(0.0, 1.0);
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(child: child!),
              if (presence > 0 && mounted && _profiles.isNotEmpty) ...[
                Positioned(
                  left: -sidePadding,
                  right: -sidePadding,
                  bottom: -_centreLine,
                  height: _centreLine + _DeckFooter.reach,
                  child: _footer(_centreLine, presence: presence, still: true),
                ),
                Positioned(
                  left: -sidePadding,
                  right: -sidePadding,
                  bottom: -_centreLine,
                  child: Opacity(
                    opacity: presence,
                    child: _BottomTabs(store: _store),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  /// Which card of today's deck this is, counting from 1.
  int _positionOf(DatingProfileData profile) =>
      _store.deckSource.indexWhere((p) => p.id == profile.id) + 1;

  @override
  Widget build(BuildContext context) {
    // The page runs to the bottom of the screen. The card ends on the centre
    // line of the tab icons, where the background blur melts its edge away.
    final centreLine = _centreLine = math.max(
      0.0,
      MediaQuery.paddingOf(context).bottom - _tabReach,
    );

    return Column(
      children: [
        SafeSpaceTopBar(
          onPicks: _openPicks,
          title: Semantics(
            label: 'SafeSpace',
            child: GestureDetector(
              onTap: () => openDeckControls(context, _store),
              child: const BrandGlyph.gradient(
                wordmarkShape,
                colors: [
                  Color(0xFFF4DA7A),
                  Color(0xFFF8C79A),
                  Color(0xFFFBB4B9),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: LayoutBuilder(
                  builder: (_, constraints) =>
                      _buildDeck(constraints, centreLine),
                ),
              ),
              // Stays in place while cards move behind it.
              if (_profiles.isNotEmpty)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: centreLine + _DeckFooter.reach,
                  child: _footer(centreLine),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Lets the cards behind lean out above the front card, but keeps their lower
/// corners from showing beside it.
class _LeanClip extends StatelessWidget {
  final double openAbove;
  final double cardWidth;
  final Widget child;
  const _LeanClip({
    required this.openAbove,
    required this.cardWidth,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => ClipPath(
    clipper: _LeanClipper(openAbove, cardWidth),
    child: child,
  );
}

class _LeanClipper extends CustomClipper<Path> {
  final double openAbove;
  final double cardWidth;
  const _LeanClipper(this.openAbove, this.cardWidth);

  @override
  Path getClip(Size size) {
    final side = (size.width - cardWidth) / 2;
    return Path()
      ..addRect(Rect.fromLTRB(-80, -200, size.width + 80, openAbove))
      ..addRect(
        Rect.fromLTRB(side, openAbove, size.width - side, size.height + 80),
      );
  }

  @override
  bool shouldReclip(_LeanClipper oldClipper) =>
      oldClipper.openAbove != openAbove || oldClipper.cardWidth != cardWidth;
}

/// Opens the user's picks. Shows the three people chosen most recently.
class _PicksPill extends StatelessWidget {
  static const double _photo = 31;
  static const double _step = 21.5;

  final List<DatingProfileData> picks;
  final VoidCallback onTap;
  final double presence;
  const _PicksPill({
    required this.picks,
    required this.onTap,
    this.presence = 1,
  });

  @override
  Widget build(BuildContext context) {
    final shown = picks.take(3).toList();
    final label = switch (picks.length) {
      0 => 'No picks yet',
      1 => 'View my pick',
      final count => 'View my $count picks',
    };

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 210,
        height: 40,
        child: _Glass(
          radius: 20,
          // The photo behind is already fully blurred here.
          tint: const Color(0xFF141014).withValues(alpha: 0.44),
          blur: 0,
          edge: 0.5,
          presence: presence,
          child: Padding(
            padding: EdgeInsets.only(left: shown.isEmpty ? 18 : 4, right: 15),
            child: Row(
              children: [
                if (shown.isNotEmpty) ...[
                  SizedBox(
                    width: _photo + _step * (shown.length - 1),
                    height: _photo,
                    child: Stack(
                      children: [
                        // Last to first, so the newest pick is on top.
                        for (var k = shown.length - 1; k >= 0; k--)
                          Positioned(
                            key: ValueKey('pick_${shown[k].id}'),
                            left: k * _step,
                            child: Container(
                              width: _photo,
                              height: _photo,
                              padding: const EdgeInsets.all(1.6),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF1C1A1C),
                              ),
                              child: _RoundPhoto(
                                photo: shown[k].photos.first,
                                size: _photo - 3.2,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10.3),
                ],
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.2,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
                const CustomPaint(size: Size(14.5, 9), painter: _ArrowPainter()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ArrowPainter extends CustomPainter {
  const _ArrowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      Path()
        ..moveTo(0.5, 4.5)
        ..lineTo(13.5, 4.5)
        ..moveTo(10, 1)
        ..lineTo(13.5, 4.5)
        ..lineTo(10, 8),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_ArrowPainter oldDelegate) => false;
}

/// Live tuning sheet for the card stack.
void openDeckControls(BuildContext hostContext, SafeSpaceStore store) {
  final cfg = store.deckStyle;
  showModalBottomSheet<void>(
    context: hostContext,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.12),
    builder: (sheetContext) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          void update(VoidCallback fn) {
            store.edit(fn);
            setModalState(() {});
          }

          return DraggableScrollableSheet(
            initialChildSize: 0.44,
            minChildSize: 0.22,
            maxChildSize: 0.85,
            expand: false,
            builder: (_, scrollController) {
              // Material, not Container: a ListTile inside a coloured
              // Container reports an error in debug builds.
              return Material(
                color: const Color(0xFF141416).withValues(alpha: 0.96),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
                clipBehavior: Clip.antiAlias,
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
                                    ClipboardData(text: cfg.toDartSnippet()),
                                  );
                                  ScaffoldMessenger.of(
                                    hostContext,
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
                                onPressed: () => update(cfg.reset),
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
                          const _SectionLabel('Photo Tone'),
                          SizedBox(
                            height: 38,
                            child: Row(
                              children: [
                                for (final (label, tone) in const [
                                  ('Mixed', null),
                                  ('Bright', PhotoTone.bright),
                                  ('Dark', PhotoTone.dark),
                                ]) ...[
                                  _FilterChipButton(
                                    label: label,
                                    selected: store.deckTone == tone,
                                    onTap: () =>
                                        update(() => store.deckTone = tone),
                                  ),
                                  const SizedBox(width: 8),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),
                          const _SectionLabel('Front Card (Index 0)'),
                          SwitchListTile.adaptive(
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'Fill remaining space',
                              style: TextStyle(fontSize: 14),
                            ),
                            value: cfg.frontFillRemaining,
                            onChanged: (v) =>
                                update(() => cfg.frontFillRemaining = v),
                          ),
                          if (!cfg.frontFillRemaining) ...[
                            _TuningSlider(
                              label: 'Width %',
                              value: cfg.frontWidthFactor,
                              min: 0.65,
                              max: 1.0,
                              display:
                              '${(cfg.frontWidthFactor * 100).round()}%',
                              onChanged: (v) =>
                                  update(() => cfg.frontWidthFactor = v),
                            ),
                            _TuningSlider(
                              label: 'Height %',
                              value: cfg.frontHeightFactor,
                              min: 0.55,
                              max: 1.0,
                              display:
                              '${(cfg.frontHeightFactor * 100).round()}%',
                              onChanged: (v) =>
                                  update(() => cfg.frontHeightFactor = v),
                            ),
                          ],
                          _TuningSlider(
                            label: 'Raise / Lower',
                            value: cfg.frontVerticalOffset,
                            min: -40,
                            max: 40,
                            display:
                            '${cfg.frontVerticalOffset.toStringAsFixed(0)} px',
                            onChanged: (v) =>
                                update(() => cfg.frontVerticalOffset = v),
                          ),
                          _TuningSlider(
                            label: 'Corner Radius',
                            value: cfg.frontRadius,
                            min: 12,
                            max: 48,
                            display: '${cfg.frontRadius.round()} px',
                            onChanged: (v) =>
                                update(() => cfg.frontRadius = v),
                          ),
                          const SizedBox(height: 12),
                          const _SectionLabel('Deck Spacing'),
                          _TuningSlider(
                            label: 'Side Padding',
                            value: cfg.horizontalPadding,
                            min: 0,
                            max: 32,
                            display: '${cfg.horizontalPadding.round()} px',
                            onChanged: (v) =>
                                update(() => cfg.horizontalPadding = v),
                          ),
                          _TuningSlider(
                            label: 'Top Gap',
                            value: cfg.topGap,
                            min: 0,
                            max: 48,
                            display: '${cfg.topGap.round()} px',
                            onChanged: (v) => update(() => cfg.topGap = v),
                          ),
                          _TuningSlider(
                            label: 'Bottom Bar Height',
                            value: cfg.bottomBarHeight,
                            min: 28,
                            max: 72,
                            display: '${cfg.bottomBarHeight.round()} px',
                            onChanged: (v) =>
                                update(() => cfg.bottomBarHeight = v),
                          ),
                          const SizedBox(height: 12),
                          const _SectionLabel('2nd Card Behind (Index 1)'),
                          _TuningSlider(
                            label: 'Width %',
                            value: cfg.secondWidthFactor,
                            min: 0.65,
                            max: 1.0,
                            display:
                            '${(cfg.secondWidthFactor * 100).round()}%',
                            onChanged: (v) =>
                                update(() => cfg.secondWidthFactor = v),
                          ),
                          _TuningSlider(
                            label: 'Raise / Lower',
                            value: cfg.secondTopOffset,
                            min: -45,
                            max: 16,
                            display:
                            '${cfg.secondTopOffset.toStringAsFixed(0)} px',
                            onChanged: (v) =>
                                update(() => cfg.secondTopOffset = v),
                          ),
                          _TuningSlider(
                            label: 'Slant',
                            value: cfg.secondSlant,
                            min: -0.14,
                            max: 0.14,
                            display:
                            '${(cfg.secondSlant * 180 / math.pi).toStringAsFixed(1)}°',
                            onChanged: (v) =>
                                update(() => cfg.secondSlant = v),
                          ),
                          _TuningSlider(
                            label: 'Dim Overlay',
                            value: cfg.secondDim,
                            min: 0.0,
                            max: 0.85,
                            display: '${(cfg.secondDim * 100).round()}%',
                            onChanged: (v) =>
                                update(() => cfg.secondDim = v),
                          ),
                          _TuningSlider(
                            label: 'Corner Radius',
                            value: cfg.secondRadius,
                            min: 12,
                            max: 48,
                            display: '${cfg.secondRadius.round()} px',
                            onChanged: (v) =>
                                update(() => cfg.secondRadius = v),
                          ),
                          const SizedBox(height: 12),
                          const _SectionLabel('3rd Card Behind (Index 2)'),
                          _TuningSlider(
                            label: 'Width %',
                            value: cfg.thirdWidthFactor,
                            min: 0.50,
                            max: 0.98,
                            display:
                            '${(cfg.thirdWidthFactor * 100).round()}%',
                            onChanged: (v) =>
                                update(() => cfg.thirdWidthFactor = v),
                          ),
                          _TuningSlider(
                            label: 'Raise / Lower',
                            value: cfg.thirdTopOffset,
                            min: -65,
                            max: 10,
                            display:
                            '${cfg.thirdTopOffset.toStringAsFixed(0)} px',
                            onChanged: (v) =>
                                update(() => cfg.thirdTopOffset = v),
                          ),
                          _TuningSlider(
                            label: 'Slant',
                            value: cfg.thirdSlant,
                            min: -0.16,
                            max: 0.16,
                            display:
                            '${(cfg.thirdSlant * 180 / math.pi).toStringAsFixed(1)}°',
                            onChanged: (v) =>
                                update(() => cfg.thirdSlant = v),
                          ),
                          _TuningSlider(
                            label: 'Dim Overlay',
                            value: cfg.thirdDim,
                            min: 0.0,
                            max: 0.9,
                            display: '${(cfg.thirdDim * 100).round()}%',
                            onChanged: (v) => update(() => cfg.thirdDim = v),
                          ),
                          _TuningSlider(
                            label: 'Corner Radius',
                            value: cfg.thirdRadius,
                            min: 12,
                            max: 48,
                            display: '${cfg.thirdRadius.round()} px',
                            onChanged: (v) =>
                                update(() => cfg.thirdRadius = v),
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

class _DockIconButton extends StatelessWidget {
  final BrandShape shape;
  final String label;
  final bool selected;
  final int badgeCount;

  /// Distance from the bottom of the screen to the middle of the icon.
  final double centreLine;

  /// On the home page the icons sit on blurred photo, so they need more light.
  final bool overPhoto;
  final VoidCallback onTap;

  const _DockIconButton({
    required this.shape,
    required this.label,
    required this.selected,
    this.badgeCount = 0,
    required this.centreLine,
    required this.overPhoto,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: badgeCount > 0 ? '$label, $badgeCount new' : label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.only(bottom: centreLine - _tabReach),
          child: Center(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                BrandGlyph(
                  shape,
                  color: selected
                      ? Colors.white
                      : overPhoto
                      ? Colors.white.withValues(alpha: 0.52)
                      : const Color(0xFF434343),
                ),
                if (badgeCount > 0)
                  Positioned(
                    top: -7,
                    left: 14,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1.5,
                      ),
                      decoration: BoxDecoration(
                        color: _pink,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '$badgeCount',
                        style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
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
          padding: const EdgeInsets.only(top: 22, right: 18),
          child: Opacity(
            opacity: opacity.clamp(0.0, 1.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.58),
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

/// Flag for the place code at the end of a location, such as "Cape Town · SA".
String _flagFor(String location) {
  const countries = {'SA': 'ZA', 'NY': 'US', 'UK': 'GB'};
  final code = location.split(' ').last;
  final country = countries[code] ?? code;
  if (!RegExp(r'^[A-Z]{2}$').hasMatch(country)) return '';
  return String.fromCharCodes([
    for (final letter in country.codeUnits) 0x1F1E6 + letter - 0x41,
  ]);
}

/// Full-height portrait card: the photo, with name, match and details at the
/// top. What sits at the bottom belongs to the page, see [_DeckFooter].
class SafeSpaceProfileCard extends StatelessWidget {
  final DatingProfileData profile;
  final double borderRadius;

  /// Cards waiting at the back show only their photo.
  final bool showDetails;

  /// Fixed photo size, so the photo does not rescale while the card grows.
  final Size? photoSize;

  const SafeSpaceProfileCard({
    super.key,
    required this.profile,
    this.borderRadius = 25.0,
    this.showDetails = true,
    this.photoSize,
  });

  @override
  Widget build(BuildContext context) {
    final photo = profile.photos.isNotEmpty ? profile.photos.first : null;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: ColoredBox(
        color: Colors.black,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final w =
            constraints.maxWidth.isFinite ? constraints.maxWidth : 363.0;
            final h =
            constraints.maxHeight.isFinite ? constraints.maxHeight : 675.0;

            return Stack(
              fit: StackFit.expand,
              children: [
                SmartProfileImage(
                  url: photo?.url ?? '',
                  fallbackGradient:
                  photo?.fallbackGradient ?? profile.accentGradient,
                  layoutSize: photoSize,
                ),
                // A light shade so white text also reads on bright photos.
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.30),
                        Colors.black.withValues(alpha: 0.16),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.14, 0.26],
                    ),
                  ),
                ),
                if (showDetails && h >= 340 && w >= 240)
                  Positioned(top: 16.5, left: 12.5, right: 12, child: _top()),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _top() {
    final flag = _flagFor(profile.locationBadge);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Flexible(
              child: Text.rich(
                TextSpan(
                  text: '${profile.name}, ',
                  children: [
                    TextSpan(
                      text: '${profile.age}',
                      style: const TextStyle(fontWeight: FontWeight.w300),
                    ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 23.3,
                  height: 1,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
            if (profile.isVerified) ...[
              const SizedBox(width: 8),
              const _VerifiedBadge(size: 16.5),
            ],
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                width: 33.5,
                height: 7.5,
                child: ColoredBox(
                  color: Colors.white.withValues(alpha: 0.22),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: (profile.compatibilityPercent / 100).clamp(
                      0.0,
                      1.0,
                    ),
                    child: const ColoredBox(color: Color(0xFF6DE5B5)),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 5.7),
            Flexible(
              child: Text(
                '${profile.compatibilityPercent}% MATCH / ${profile.marriageTimeline}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 10,
                  height: 1,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8.5),
        Wrap(
          spacing: 4,
          runSpacing: 4,
          children: [
            _detail(
              leading: flag.isEmpty
                  ? null
                  : Text(
                flag,
                style: const TextStyle(fontSize: 12.5, height: 1),
              ),
              label: profile.locationBadge.replaceAll('·', '•'),
            ),
            if (profile.genotype.isNotEmpty)
              _detail(
                leading: BrandGlyph(dropShape, color: const Color(0xFFE4E4E4)),
                label: profile.genotype,
              ),
          ],
        ),
      ],
    );
  }

  Widget _detail({Widget? leading, required String label}) => _Glass(
    radius: 11.5,
    tint: Colors.black.withValues(alpha: 0.40),
    child: SizedBox(
      height: 23,
      child: Padding(
        padding: const EdgeInsets.only(left: 9, right: 10.5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) ...[leading, const SizedBox(width: 4.5)],
            Text(
              label,
              maxLines: 1,
              softWrap: false,
              style: TextStyle(
                fontSize: 11.4,
                height: 1,
                fontWeight: FontWeight.w500,
                color: Colors.white.withValues(alpha: 0.80),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// What the footer says about one person.
class _FooterFacts {
  final String name;
  final int position;
  final bool likesYou;
  final bool isPick;
  final bool isMatch;

  const _FooterFacts({
    required this.name,
    required this.position,
    required this.likesYou,
    required this.isPick,
    required this.isMatch,
  });

  bool get hasPill => isPick || likesYou;

  (String, String) get pill => isMatch
      ? ('You and $name matched', '❤️')
      : isPick
      ? ('You chose $name', '❤️')
      : ('Likes you', '😍');
}

/// The bottom of the home page: background blur, "Likes you", INTRO count, heart
/// and "View my picks". It stays in place while cards move behind it, and its
/// content moves from the front person to the next one along with the finger.
class _DeckFooter extends StatelessWidget {
  /// Height above the line where the card ends.
  static const double reach = 224;

  final _FooterFacts current;
  final _FooterFacts next;

  /// 0 shows [current], 1 shows [next].
  final double change;
  final int total;

  /// How far the heart swells, from 0 to 1.
  final double pulse;
  final double sidePadding;
  final double centreLine;
  final double presence;
  final List<DatingProfileData> picks;
  final VoidCallback? onLike;
  final VoidCallback? onOpenPicks;
  final GestureDragStartCallback? onPanStart;
  final GestureDragUpdateCallback? onPanUpdate;
  final GestureDragEndCallback? onPanEnd;

  const _DeckFooter({
    required this.current,
    required this.next,
    required this.change,
    required this.total,
    this.pulse = 0,
    required this.sidePadding,
    required this.centreLine,
    this.presence = 1,
    required this.picks,
    this.onLike,
    this.onOpenPicks,
    this.onPanStart,
    this.onPanUpdate,
    this.onPanEnd,
  });

  /// The person most of the footer is about right now.
  _FooterFacts get _shown => change < 0.5 ? current : next;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: IgnorePointer(child: _ProgressiveBlur(strength: presence)),
        ),
        Positioned(
          left: sidePadding + 11,
          bottom: centreLine + 76,
          child: IgnorePointer(child: _status()),
        ),
        Positioned(
          right: sidePadding + 9,
          bottom: centreLine + 69.8,
          child: _heart(),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: centreLine + 26,
          child: Center(
            child: _PicksPill(
              picks: picks,
              onTap: onOpenPicks ?? () {},
              presence: presence,
            ),
          ),
        ),
      ],
    );
  }

  Widget _status() {
    final pillPresence =
        presence *
            ((current.hasPill ? 1 - change : 0.0) + (next.hasPill ? change : 0.0))
                .clamp(0.0, 1.0);
    // A person without a pill has no words to change to or from.
    final from = current.hasPill ? current.pill : next.pill;
    final to = next.hasPill ? next.pill : current.pill;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (pillPresence > 0.01) ...[
          Transform.scale(
            scale: 0.92 + 0.08 * pillPresence,
            alignment: Alignment.centerLeft,
            child: _Glass(
              radius: 13.5,
              tint: Colors.white.withValues(alpha: 0.80),
              blur: 0,
              presence: pillPresence,
              child: SizedBox(
                height: 27,
                child: from == to
                    ? _pillLabel(from)
                    : _Blend(
                  from: _pillLabel(from),
                  to: _pillLabel(to),
                  progress: change,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
        Padding(
          padding: const EdgeInsets.only(left: 2.6),
          child: Opacity(opacity: presence, child: _intro()),
        ),
      ],
    );
  }

  Widget _pillLabel((String, String) pill) => Padding(
    padding: const EdgeInsets.only(left: 11, right: 8.5),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 190),
          child: Text(
            pill.$1,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11.2,
              height: 1,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(pill.$2, style: const TextStyle(fontSize: 12.5, height: 1)),
      ],
    ),
  );

  Widget _intro() {
    Widget text(String value) => Text(
      value,
      maxLines: 1,
      softWrap: false,
      style: TextStyle(
        fontSize: 10.2,
        height: 1,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.75,
        color: Colors.white.withValues(alpha: 0.86),
        shadows: const [Shadow(color: Color(0x59000000), blurRadius: 6)],
      ),
    );
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    return Semantics(
      label: 'Introduction ${_shown.position} of $total',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          text('INTRO'),
          const SizedBox(width: 3.2),
          current.position == next.position
              ? text(twoDigits(current.position))
              : _Blend(
            from: text(twoDigits(current.position)),
            to: text(twoDigits(next.position)),
            progress: change,
            rise: 7,
          ),
          const SizedBox(width: 3.2),
          text('/ ${twoDigits(total)}'),
        ],
      ),
    );
  }

  Widget _heart() {
    final liked =
        (current.isPick ? 1 - change : 0.0) + (next.isPick ? change : 0.0);

    return Semantics(
      button: true,
      label: _shown.isPick ? 'You chose ${_shown.name}' : 'Like ${_shown.name}',
      child: Transform.scale(
        scale: 1 + pulse * 0.10,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onLike,
          // A swipe may also start on the heart.
          onPanStart: onPanStart,
          onPanUpdate: onPanUpdate,
          onPanEnd: onPanEnd,
          child: SizedBox.square(
            dimension: 64.7,
            child: _Glass(
              radius: 32.35,
              tint: Color.lerp(
                Colors.white.withValues(alpha: 0.15),
                _pink.withValues(alpha: 0.72),
                liked.clamp(0.0, 1.0),
              )!,
              blur: 12,
              edge: 0.9,
              presence: presence,
              child: Center(child: BrandGlyph(heartShape, color: Colors.white)),
            ),
          ),
        ),
      ),
    );
  }
}

/// Changes one line of content into another as [progress] goes from 0 to 1. The
/// width follows, and [rise] moves the content up a little as it changes.
class _Blend extends StatelessWidget {
  final Widget from;
  final Widget to;
  final double progress;
  final double rise;

  const _Blend({
    required this.from,
    required this.to,
    required this.progress,
    this.rise = 0,
  });

  @override
  Widget build(BuildContext context) {
    if (progress <= 0) return from;
    if (progress >= 1) return to;

    Widget room(Widget child, double share) => Align(
      alignment: Alignment.centerLeft,
      widthFactor: share,
      child: Opacity(opacity: 0, child: child),
    );
    Widget layer(Widget child, double opacity, double shift) =>
        Positioned.fill(
          child: OverflowBox(
            alignment: Alignment.centerLeft,
            minWidth: 0,
            maxWidth: double.infinity,
            child: Transform.translate(
              offset: Offset(0, shift),
              child: Opacity(opacity: opacity.clamp(0.0, 1.0), child: child),
            ),
          ),
        );

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Unseen. Gives the width between the two.
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [room(from, 1 - progress), room(to, progress)],
        ),
        layer(from, 1 - progress / 0.55, -rise * progress),
        layer(to, (progress - 0.45) / 0.55, rise * (1 - progress)),
      ],
    );
  }
}

/// Background blur that grows from nothing at the top to very soft at the
/// bottom. It blurs whatever is behind it live, with no visible starting line.
///
/// Each step blurs the result of the one before, and fades in down the page.
class _ProgressiveBlur extends StatelessWidget {
  /// Blur, where it starts and where it is complete, as shares of the height.
  static const List<(double, double, double)> _steps = [
    (2.5, 0.00, 0.34),
    (9, 0.14, 0.54),
    (28, 0.36, 0.82),
  ];

  final double strength;
  const _ProgressiveBlur({this.strength = 1});

  @override
  Widget build(BuildContext context) {
    if (strength <= 0) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (_, constraints) {
        final height = constraints.maxHeight;
        return Stack(
          children: [
            for (final (sigma, start, end) in _steps)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: height * (1 - start),
                child: ClipRect(
                  child: BackdropFilter(
                    filter: ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
                    // Painted into the blurred picture itself, this keeps only
                    // as much of it as the fade allows at each height.
                    child: CustomPaint(
                      size: Size.infinite,
                      willChange: true,
                      painter: _EasedFadePainter(
                        strength: strength,
                        end: (end - start) / (1 - start),
                        blendMode: BlendMode.dstIn,
                      ),
                    ),
                  ),
                ),
              ),
            // A soft dim keeps white text and icons readable on bright photos.
            Positioned.fill(
              child: CustomPaint(
                painter: _EasedFadePainter(strength: strength * 0.48, end: 0.80),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Black that eases in from the top, slow at both ends so no edge shows.
class _EasedFadePainter extends CustomPainter {
  static const int _stops = 12;

  final double strength;

  /// Share of the height at which [strength] is reached.
  final double end;
  final BlendMode blendMode;

  const _EasedFadePainter({
    required this.strength,
    required this.end,
    this.blendMode = BlendMode.srcOver,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..blendMode = blendMode
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            for (var i = 0; i <= _stops; i++)
              Colors.black.withValues(
                alpha: strength * Curves.easeInOut.transform(i / _stops),
              ),
          ],
          stops: [for (var i = 0; i <= _stops; i++) end * i / _stops],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_EasedFadePainter oldDelegate) =>
      oldDelegate.strength != strength ||
          oldDelegate.end != end ||
          oldDelegate.blendMode != blendMode;
}

/// Marks someone the user has chosen, on cards and on the full profile.
class _ChosenPill extends StatelessWidget {
  final String label;
  const _ChosenPill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: _pink,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.favorite_rounded, size: 13, color: Colors.white),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DarkMetaPill extends StatelessWidget {
  final Widget leading;
  final String label;

  const _DarkMetaPill({required this.leading, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.42),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          leading,
          const SizedBox(width: 5),
          Text(
            label,
            maxLines: 1,
            softWrap: false,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

/// Full profile view reached via Hero transition; includes multi-photo switcher,
/// bio, marriage/family details, interests/values, and thoughtful prompts.
class UserProfileDetailScreen extends StatefulWidget {
  final DatingProfileData profile;
  final double cardRadius;

  /// Matches the photo this page was opened from. Defaults to the profile id.
  final Object? heroTag;
  final VoidCallback? onLike;
  final VoidCallback? onPass;

  const UserProfileDetailScreen({
    super.key,
    required this.profile,
    this.cardRadius = 36.0,
    this.heroTag,
    this.onLike,
    this.onPass,
  });

  @override
  State<UserProfileDetailScreen> createState() => _UserProfileDetailScreenState();
}

class _UserProfileDetailScreenState extends State<UserProfileDetailScreen> {
  int _photoIndex = 0;
  bool _isPick = false;
  bool _isMatch = false;

  /// Set once Like or Pass is tapped, so the buttons do not change while the
  /// page is closing.
  bool _leaving = false;

  void _leaveWith(VoidCallback? action) {
    if (_leaving) return;
    _leaving = true;
    if (action != null) {
      action();
    } else {
      Navigator.of(context).pop();
    }
  }

  void _selectPhoto(int index) {
    if (widget.profile.photos.isEmpty) return;
    setState(() {
      _photoIndex = index.clamp(0, widget.profile.photos.length - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.profile;
    final store = SafeSpaceScope.of(context);
    if (!_leaving) {
      _isPick = store.isLiked(p.id);
      _isMatch = store.isMatched(p.id);
    }
    final screenH = MediaQuery.sizeOf(context).height;
    final heroHeight = (screenH * 0.56).clamp(320.0, 490.0);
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
            size: 26,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          '${p.name}, ${p.age}',
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        actions: [
          if (p.id != _signedInUser.id)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Chip(
                backgroundColor: const Color(0xFF141416),
                side: BorderSide.none,
                label: Text(
                  '${p.compatibilityPercent}% Match',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF9DF0D2),
                  ),
                ),
              ),
            ),
        ],
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 110),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Hero(
                  tag: widget.heroTag ?? p.id,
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
                              fallbackGradient: activePhoto?.fallbackGradient ??
                                  p.accentGradient,
                            ),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withValues(alpha: 0.80),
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
                                  Row(
                                    children: [
                                      Text(
                                        '${p.name}, ${p.age}',
                                        style: const TextStyle(
                                          fontSize: 27,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                        ),
                                      ),
                                      if (p.isVerified) ...[
                                        const SizedBox(width: 7),
                                        const _VerifiedBadge(size: 20),
                                      ],
                                    ],
                                  ),
                                  if (activePhoto != null) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      activePhoto.caption,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color:
                                        Colors.white.withValues(alpha: 0.85),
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

                if (p.photos.isNotEmpty)
                  SizedBox(
                    height: 76,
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
                            width: 62,
                            padding: EdgeInsets.all(isSelected ? 2 : 0),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFF6DE5B5)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(17),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: SmartProfileImage(
                                url: photo.url,
                                fallbackGradient: photo.fallbackGradient,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                const SizedBox(height: 18),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF141416),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (_isPick)
                            _ChosenPill(
                              label: _isMatch ? 'Matched' : 'In your picks',
                            ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF6DE5B5)
                                  .withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              p.marriageTimeline,
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.4,
                                color: Color(0xFF9DF0D2),
                              ),
                            ),
                          ),
                          _DarkMetaPill(
                            leading: const Icon(
                              Icons.location_on_rounded,
                              size: 12,
                              color: Color(0xFFFBBF24),
                            ),
                            label: p.locationBadge,
                          ),
                          if (p.genotype.isNotEmpty)
                            _DarkMetaPill(
                              leading: const Icon(
                                Icons.water_drop_rounded,
                                size: 12,
                                color: Color(0xFFE2E8F0),
                              ),
                              label: p.genotype,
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

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF141416),
                    borderRadius: BorderRadius.circular(26),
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
                                width: 116,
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

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF141416),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'VALUES & PRIORITIES',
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

                ...p.prompts.map((prompt) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF141416),
                        borderRadius: BorderRadius.circular(26),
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
      // Hidden where there is nothing to decide: your own preview and chats.
      bottomNavigationBar: widget.onLike == null && widget.onPass == null
          ? null
          : SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 14),
          child: _isPick
              ? SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: _isMatch
                    ? const Color(0xFF6DE5B5)
                    : const Color(0xFF1C1C1E),
                foregroundColor: _isMatch ? Colors.black : Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              onPressed: () {
                final thread = store.threadWith(p.id);
                if (thread != null) {
                  openChat(Navigator.of(context), thread);
                } else {
                  store.withdrawLike(p);
                }
              },
              icon: Icon(
                _isMatch ? Icons.chat_bubble_rounded : Icons.undo_rounded,
                size: 20,
              ),
              label: Text(
                _isMatch ? 'Message ${p.name}' : 'Remove from my picks',
              ),
            ),
          )
              : Row(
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
                  onPressed: () => _leaveWith(widget.onPass),
                  icon: const Icon(Icons.close_rounded, size: 20),
                  label: const Text('Pass'),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6DE5B5),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  onPressed: () => _leaveWith(widget.onLike),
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

// ---------------------------------------------------------------------------
// Profile tile used by Discover and Liked You
// ---------------------------------------------------------------------------

class ProfileTile extends StatelessWidget {
  final DatingProfileData profile;
  final String heroTag;
  final VoidCallback onTap;
  final Widget? corner;

  const ProfileTile({
    super.key,
    required this.profile,
    required this.heroTag,
    required this.onTap,
    this.corner,
  });

  @override
  Widget build(BuildContext context) {
    final photo = profile.photos.first;

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Hero(
            tag: heroTag,
            child: Material(
              color: Colors.transparent,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    SmartProfileImage(
                      url: photo.url,
                      fallbackGradient: photo.fallbackGradient,
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.82),
                          ],
                          stops: const [0.45, 1.0],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 10,
            left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${profile.compatibilityPercent}%',
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF9DF0D2),
                ),
              ),
            ),
          ),
          if (corner != null) Positioned(top: 4, right: 4, child: corner!),
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        '${profile.name}, ${profile.age}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    if (profile.isVerified) ...[
                      const SizedBox(width: 5),
                      const _VerifiedBadge(size: 15),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  profile.locationBadge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Colors.white.withValues(alpha: 0.82),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _FilterChipButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: selected ? Colors.white : const Color(0xFF1C1C1E),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            label,
            maxLines: 1,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: selected
                  ? Colors.black
                  : Colors.white.withValues(alpha: 0.82),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Discover
// ---------------------------------------------------------------------------

enum _DiscoverFilter {
  all('All'),
  nigeria('In Nigeria'),
  abroad('Outside Nigeria'),
  topMatch('90%+ match'),
  genotypeAA('AA genotype'),
  verified('Verified');

  final String label;
  const _DiscoverFilter(this.label);

  bool accepts(DatingProfileData p) => switch (this) {
    _DiscoverFilter.all => true,
    _DiscoverFilter.nigeria => p.locationBadge.endsWith('NG'),
    _DiscoverFilter.abroad => !p.locationBadge.endsWith('NG'),
    _DiscoverFilter.topMatch => p.compatibilityPercent >= 90,
    _DiscoverFilter.genotypeAA => p.genotype.startsWith('AA'),
    _DiscoverFilter.verified => p.isVerified,
  };
}

class DiscoverTab extends StatefulWidget {
  const DiscoverTab({super.key});

  @override
  State<DiscoverTab> createState() => _DiscoverTabState();
}

class _DiscoverTabState extends State<DiscoverTab> {
  final TextEditingController _search = TextEditingController();
  final ScrollController _scroll = ScrollController();
  _DiscoverFilter _filter = _DiscoverFilter.all;

  @override
  void dispose() {
    _search.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _updateResults(VoidCallback change) {
    setState(change);
    _backToTop(_scroll);
  }

  bool _matchesSearch(DatingProfileData p) {
    final query = _search.text.trim().toLowerCase();
    if (query.isEmpty) return true;
    return [
      p.name,
      p.locationBadge,
      p.aboutDetails['Profession'] ?? '',
      p.aboutDetails['Languages'] ?? '',
      ...p.interests,
    ].any((text) => text.toLowerCase().contains(query));
  }

  @override
  Widget build(BuildContext context) {
    final store = SafeSpaceScope.of(context);
    final results = store.everyone
        .where((p) => _filter.accepts(p) && _matchesSearch(p))
        .toList();

    return _CollapsingTabPage(
      title: 'Discover',
      controller: _scroll,
      stickyHeight: 66,
      sticky: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
        child: SizedBox(
          height: 48,
          child: TextField(
            controller: _search,
            onChanged: (_) => _updateResults(() {}),
            onTapOutside: (_) => FocusScope.of(context).unfocus(),
            textInputAction: TextInputAction.search,
            style: const TextStyle(fontSize: 15, color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Name, city, work or interest',
              hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.55)),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: Colors.white.withValues(alpha: 0.6),
              ),
              suffixIcon: _search.text.isEmpty
                  ? null
                  : IconButton(
                tooltip: 'Clear search',
                icon: const Icon(Icons.close_rounded, size: 20),
                onPressed: () => _updateResults(_search.clear),
              ),
              filled: true,
              fillColor: const Color(0xFF1C1C1E),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ),
      collapsingHeight: 48,
      collapsing: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: _DiscoverFilter.values.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, index) {
            final filter = _DiscoverFilter.values[index];
            return _FilterChipButton(
              label: filter.label,
              selected: filter == _filter,
              onTap: () => _updateResults(() => _filter = filter),
            );
          },
        ),
      ),
      sliver: results.isEmpty
          ? const SliverFillRemaining(
        hasScrollBody: false,
        child: _EmptyState(
          icon: Icons.search_off_rounded,
          title: 'No one fits that yet',
          message: 'Try another city, or choose All to see everyone.',
        ),
      )
          : SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        sliver: SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 240,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.7,
          ),
          itemCount: results.length,
          itemBuilder: (_, index) {
            final profile = results[index];
            final liked = store.isLiked(profile.id);
            final matched = store.isMatched(profile.id);
            final heroTag = 'discover_${profile.id}';

            return ProfileTile(
              key: ValueKey(heroTag),
              profile: profile,
              heroTag: heroTag,
              onTap: () => openProfile(
                context,
                profile,
                heroTag: heroTag,
                onLike: () {
                  Navigator.of(context).pop();
                  likeAndAnnounce(context, profile);
                },
                onPass: () => Navigator.of(context).pop(),
              ),
              corner: IconButton(
                tooltip: matched
                    ? 'Open chat with ${profile.name}'
                    : liked
                    ? 'Remove ${profile.name} from my picks'
                    : 'Like ${profile.name}',
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.5),
                  foregroundColor: liked ? _pink : Colors.white,
                  minimumSize: const Size(38, 38),
                ),
                icon: Icon(
                  matched
                      ? Icons.chat_bubble_rounded
                      : liked
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  size: 19,
                ),
                onPressed: () {
                  if (matched) {
                    openChat(
                      Navigator.of(context),
                      store.threadWith(profile.id)!,
                    );
                  } else if (liked) {
                    store.withdrawLike(profile);
                  } else {
                    likeAndAnnounce(context, profile);
                  }
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Liked You
// ---------------------------------------------------------------------------

class LikedYouTab extends StatefulWidget {
  const LikedYouTab({super.key});

  @override
  State<LikedYouTab> createState() => _LikedYouTabState();
}

class _LikedYouTabState extends State<LikedYouTab> {
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _show({required bool picks}) {
    SafeSpaceScope.of(context).openLikes(picks: picks);
    _backToTop(_scroll);
  }

  @override
  Widget build(BuildContext context) {
    final store = SafeSpaceScope.of(context);
    final received = store.likesYou;
    final picks = store.picks;
    final showPicks = store.showPicks;
    final people = showPicks ? picks : received;

    return _CollapsingTabPage(
      title: 'Liked You',
      controller: _scroll,
      stickyHeight: 60,
      sticky: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: SizedBox(
          height: 40,
          child: Row(
            children: [
              Expanded(
                child: _FilterChipButton(
                  label: 'Likes you · ${received.length}',
                  selected: !showPicks,
                  onTap: () => _show(picks: false),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _FilterChipButton(
                  label: 'My picks · ${picks.length}',
                  selected: showPicks,
                  onTap: () => _show(picks: true),
                ),
              ),
            ],
          ),
        ),
      ),
      sliver: people.isEmpty
          ? SliverFillRemaining(
        hasScrollBody: false,
        child: _EmptyState(
          icon: Icons.favorite_border_rounded,
          title: showPicks ? 'No picks yet' : 'You’re all caught up',
          message: showPicks
              ? 'Everyone you choose and like is kept here.'
              : 'New likes will appear here. People you chose are in My picks.',
        ),
      )
          : SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        sliver: SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 240,
            mainAxisSpacing: 14,
            crossAxisSpacing: 12,
            childAspectRatio: 0.6,
          ),
          itemCount: people.length,
          itemBuilder: (_, index) {
            final profile = people[index];
            final heroTag = 'liked_${profile.id}';

            void accept() => likeAndAnnounce(context, profile);
            void refuse() => store.decline(profile);
            final thread = store.threadWith(profile.id);

            return Column(
              key: ValueKey(heroTag),
              children: [
                Expanded(
                  child: ProfileTile(
                    profile: profile,
                    heroTag: heroTag,
                    onTap: () => openProfile(
                      context,
                      profile,
                      heroTag: heroTag,
                      onLike: () {
                        Navigator.of(context).pop();
                        accept();
                      },
                      onPass: () {
                        Navigator.of(context).pop();
                        refuse();
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 40,
                  child: showPicks
                      ? _TileButton(
                    label: thread != null ? 'Message' : 'Remove',
                    color: thread != null ? _mint : const Color(0xFF1C1C1E),
                    textColor: thread != null ? Colors.black : Colors.white,
                    onTap: () => thread != null
                        ? openChat(Navigator.of(context), thread)
                        : store.withdrawLike(profile),
                  )
                      : Row(
                    children: [
                      Expanded(
                        child: _TileButton(
                          label: 'Pass',
                          color: const Color(0xFF1C1C1E),
                          textColor: Colors.white,
                          onTap: refuse,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _TileButton(
                          label: 'Like',
                          color: _mint,
                          textColor: Colors.black,
                          onTap: accept,
                        ),
                      ),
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

class _TileButton extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;
  const _TileButton({
    required this.label,
    required this.color,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(999),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Text(
            label,
            maxLines: 1,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Chats
// ---------------------------------------------------------------------------

String _chatTime(DateTime time) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(time.year, time.month, time.day);
  if (day == today) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
  // Rounded so a clock change does not shift the day count.
  final daysAgo = (today.difference(day).inHours / 24).round();
  if (daysAgo == 1) return 'Yesterday';
  return '${time.day}/${time.month}';
}

class ChatsTab extends StatelessWidget {
  const ChatsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final store = SafeSpaceScope.of(context);
    final newMatches = store.threads.where((t) => t.messages.isEmpty).toList()
      ..sort((a, b) => b.matchedAt.compareTo(a.matchedAt));
    final active = store.threads.where((t) => t.messages.isNotEmpty).toList()
      ..sort((a, b) => b.lastActivity.compareTo(a.lastActivity));

    return Column(
      children: [
        const SafeSpaceTopBar(title: _TabTitle('Chats')),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(top: 10, bottom: 12),
            children: [
              if (newMatches.isNotEmpty) ...[
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: _SectionLabel('New matches'),
                ),
                SizedBox(
                  height: 106,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: newMatches.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      final thread = newMatches[index];
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => openChat(Navigator.of(context), thread),
                        child: SizedBox(
                          width: 72,
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(2.5),
                                decoration: const BoxDecoration(
                                  color: _mint,
                                  shape: BoxShape.circle,
                                ),
                                child: _RoundPhoto(
                                  photo: thread.profile.photos.first,
                                  size: 64,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                thread.profile.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
              ],
              if (active.isNotEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: _SectionLabel('Conversations'),
                ),
              for (final thread in active) _ConversationRow(thread: thread),
            ],
          ),
        ),
      ],
    );
  }
}

class _ConversationRow extends StatelessWidget {
  final ChatThread thread;
  const _ConversationRow({required this.thread});

  @override
  Widget build(BuildContext context) {
    final last = thread.messages.last;
    final unread = thread.unread > 0;

    return InkWell(
      onTap: () => openChat(Navigator.of(context), thread),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            _RoundPhoto(photo: thread.profile.photos.first, size: 56),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          thread.profile.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      if (thread.profile.isVerified) ...[
                        const SizedBox(width: 5),
                        const _VerifiedBadge(size: 14),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    last.fromMe ? 'You: ${last.text}' : last.text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: unread ? FontWeight.w600 : FontWeight.w400,
                      color: Colors.white.withValues(
                        alpha: unread ? 0.95 : 0.62,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _chatTime(last.sentAt),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: 6),
                if (unread)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: _pink,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${thread.unread}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  )
                else
                  const SizedBox(height: 18),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ChatThreadScreen extends StatefulWidget {
  final ChatThread thread;
  const ChatThreadScreen({super.key, required this.thread});

  @override
  State<ChatThreadScreen> createState() => _ChatThreadScreenState();
}

class _ChatThreadScreenState extends State<ChatThreadScreen> {
  final TextEditingController _draft = TextEditingController();
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) SafeSpaceScope.of(context).markRead(widget.thread);
    });
  }

  @override
  void dispose() {
    _draft.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _send() {
    final text = _draft.text.trim();
    if (text.isEmpty) return;
    SafeSpaceScope.of(context).sendMessage(widget.thread, text);
    _draft.clear();
  }

  void _useOpener(String text) {
    _draft.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    _focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    SafeSpaceScope.of(context); // Rebuild when a message is added.
    final profile = widget.thread.profile;
    final messages = widget.thread.messages;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 0,
        title: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => openProfile(context, profile),
          child: Row(
            children: [
              _RoundPhoto(photo: profile.photos.first, size: 38),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  profile.name,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              if (profile.isVerified) ...[
                const SizedBox(width: 6),
                const _VerifiedBadge(size: 15),
              ],
            ],
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: messages.isEmpty
                  ? _ChatOpeners(profile: profile, onChoose: _useOpener)
                  : ListView.builder(
                reverse: true,
                keyboardDismissBehavior:
                ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                itemCount: messages.length,
                itemBuilder: (_, index) => _MessageBubble(
                  message: messages[messages.length - 1 - index],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 6, 8, 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _draft,
                      focusNode: _focus,
                      minLines: 1,
                      maxLines: 4,
                      textCapitalization: TextCapitalization.sentences,
                      style: const TextStyle(fontSize: 15, color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Message ${profile.name}',
                        hintStyle: TextStyle(
                          color: Colors.white.withValues(alpha: 0.55),
                        ),
                        filled: true,
                        fillColor: const Color(0xFF1C1C1E),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    tooltip: 'Send',
                    onPressed: _send,
                    icon: const Icon(Icons.send_rounded, color: _mint),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;
  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final mine = message.fromMe;

    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.fromLTRB(14, 9, 14, 8),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.76,
        ),
        decoration: BoxDecoration(
          color: mine ? _mint : const Color(0xFF232326),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              message.text,
              style: TextStyle(
                fontSize: 15,
                height: 1.35,
                color: mine ? Colors.black : Colors.white,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              _chatTime(message.sentAt),
              style: TextStyle(
                fontSize: 11,
                color: (mine ? Colors.black : Colors.white).withValues(
                  alpha: 0.62,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shown before the first message. Tapping an opener puts it in the text box.
class _ChatOpeners extends StatelessWidget {
  final DatingProfileData profile;
  final ValueChanged<String> onChoose;
  const _ChatOpeners({required this.profile, required this.onChoose});

  @override
  Widget build(BuildContext context) {
    final openers = [
      'Hi ${profile.name}, I enjoyed reading your profile. How is your week?',
      'What does a strong marriage look like to you?',
      if (profile.interests.isNotEmpty)
        'I saw “${profile.interests.first}” on your profile. Tell me more?',
    ];

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _RoundPhoto(photo: profile.photos.first, size: 96),
            const SizedBox(height: 14),
            Text(
              'You and ${profile.name} matched',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 18),
            for (final opener in openers)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Material(
                  color: _surface,
                  borderRadius: BorderRadius.circular(18),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => onChoose(opener),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      child: Text(
                        opener,
                        style: const TextStyle(
                          fontSize: 14.5,
                          height: 1.35,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// My profile
// ---------------------------------------------------------------------------

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  static const List<String> _timelines = [
    'MARRY WITHIN 1 YEAR',
    'MARRY WITHIN 1–2 YEARS',
    'MARRY WITHIN 2 YEARS',
  ];

  Future<void> _editBio(BuildContext context, SafeSpaceStore store) async {
    final text = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: _surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => _EditBioSheet(initialText: store.myBio),
    );
    if (text != null) store.edit(() => store.myBio = text);
  }

  void _leaveTo(BuildContext context, SafeSpaceStore store, HomeTab tab) {
    store.goTo(tab);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final store = SafeSpaceScope.of(context);
    final me = store.me;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const _TabTitle('My profile'),
        actions: [
          TextButton(
            onPressed: () => openProfile(context, me, heroTag: 'my_preview'),
            child: const Text('Preview', style: TextStyle(color: _mint)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
          children: [
            Center(child: _RoundPhoto(photo: me.photos.first, size: 116)),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    '${me.name}, ${me.age}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.4,
                    ),
                  ),
                ),
                if (me.isVerified) ...[
                  const SizedBox(width: 7),
                  const _VerifiedBadge(size: 19),
                ],
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${me.locationBadge}  ·  ${me.aboutDetails['Profession']}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withValues(alpha: 0.68),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                _ProfileCount(
                  count: store.likesYou.length,
                  label: 'Likes you',
                  onTap: () {
                    store.openLikes(picks: false);
                    Navigator.of(context).pop();
                  },
                ),
                const SizedBox(width: 10),
                _ProfileCount(
                  count: store.picks.length,
                  label: 'My picks',
                  onTap: () {
                    store.openLikes(picks: true);
                    Navigator.of(context).pop();
                  },
                ),
                const SizedBox(width: 10),
                _ProfileCount(
                  count: store.threads.length,
                  label: 'Matches',
                  onTap: () => _leaveTo(context, store, HomeTab.chats),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _ProfilePanel(
              title: 'About me',
              action: TextButton(
                onPressed: () => _editBio(context, store),
                child: const Text('Edit', style: TextStyle(color: _mint)),
              ),
              child: Text(
                me.bio,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: Colors.white,
                ),
              ),
            ),
            _ProfilePanel(
              title: 'Marriage timeline',
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final option in _timelines)
                    SizedBox(
                      height: 38,
                      child: IntrinsicWidth(
                        child: _FilterChipButton(
                          label: option
                              .replaceFirst('MARRY WITHIN ', '')
                              .toLowerCase(),
                          selected: store.myTimeline == option,
                          onTap: () =>
                              store.edit(() => store.myTimeline = option),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            _ProfilePanel(
              title: 'My photos',
              child: SizedBox(
                height: 132,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: me.photos.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (_, index) => ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: SizedBox(
                      width: 94,
                      child: SmartProfileImage(
                        url: me.photos[index].url,
                        fallbackGradient: me.photos[index].fallbackGradient,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            _ProfilePanel(
              title: 'Settings',
              child: Column(
                children: [
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    activeTrackColor: _mint,
                    title: const Text('Show my genotype'),
                    subtitle: const Text('Turn off to hide it on your profile'),
                    value: store.showGenotype,
                    onChanged: (value) =>
                        store.edit(() => store.showGenotype = value),
                  ),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    activeTrackColor: _mint,
                    title: const Text('New match alerts'),
                    subtitle: const Text('Show a notice when you match'),
                    value: store.matchAlerts,
                    onChanged: (value) =>
                        store.edit(() => store.matchAlerts = value),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Deck controls'),
                    subtitle: const Text('Card layout and photo tone'),
                    trailing: const Icon(Icons.tune_rounded),
                    onTap: () {
                      final navigator = Navigator.of(context);
                      _leaveTo(context, store, HomeTab.marriage);
                      openDeckControls(navigator.context, store);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileCount extends StatelessWidget {
  final int count;
  final String label;
  final VoidCallback onTap;
  const _ProfileCount({
    required this.count,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: _surface,
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Column(
              children: [
                Text(
                  '$count',
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.68),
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

class _ProfilePanel extends StatelessWidget {
  final String title;
  final Widget? action;
  final Widget child;
  const _ProfilePanel({required this.title, this.action, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Material(
        color: _surface,
        borderRadius: BorderRadius.circular(26),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 40,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white.withValues(alpha: 0.68),
                        ),
                      ),
                    ),
                    if (action != null) action!,
                  ],
                ),
              ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _EditBioSheet extends StatefulWidget {
  final String initialText;
  const _EditBioSheet({required this.initialText});

  @override
  State<_EditBioSheet> createState() => _EditBioSheetState();
}

class _EditBioSheetState extends State<_EditBioSheet> {
  late final TextEditingController _text = TextEditingController(
    text: widget.initialText,
  );

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _TabTitle('About me'),
              const SizedBox(height: 14),
              TextField(
                controller: _text,
                autofocus: true,
                minLines: 3,
                maxLines: 6,
                maxLength: 300,
                textCapitalization: TextCapitalization.sentences,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.45,
                  color: Colors.white,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF1F1F22),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _mint,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: const StadiumBorder(),
                ),
                onPressed: () {
                  final text = _text.text.trim();
                  if (text.isNotEmpty) Navigator.of(context).pop(text);
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// My picks
// ---------------------------------------------------------------------------

class _PicksSheet extends StatelessWidget {
  final ValueChanged<DatingProfileData> onOpen;
  final ValueChanged<ChatThread> onMessage;
  const _PicksSheet({required this.onOpen, required this.onMessage});

  @override
  Widget build(BuildContext context) {
    final store = SafeSpaceScope.of(context);
    final picks = store.picks;

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: _TabTitle(
                picks.isEmpty ? 'My picks' : 'My picks · ${picks.length}',
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 4, 14),
              child: Text(
                picks.isEmpty
                    ? 'Swipe right or tap the heart to choose someone.'
                    : 'People you have chosen and liked',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.68),
                ),
              ),
            ),
            for (final pick in picks)
              InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () => onOpen(pick),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: SizedBox(
                          width: 74,
                          height: 96,
                          child: SmartProfileImage(
                            url: pick.photos.first.url,
                            fallbackGradient: pick.photos.first.fallbackGradient,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${pick.name}, ${pick.age}',
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${pick.compatibilityPercent}% match  ·  ${pick.locationBadge}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF9DF0D2),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              store.isMatched(pick.id)
                                  ? 'You matched. Say hello.'
                                  : 'Waiting for ${pick.name} to like you back',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.35,
                                color: Colors.white.withValues(alpha: 0.75),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (store.threadWith(pick.id) case final thread?)
                        IconButton(
                          tooltip: 'Message ${pick.name}',
                          onPressed: () => onMessage(thread),
                          icon: const Icon(
                            Icons.chat_bubble_rounded,
                            size: 21,
                            color: _mint,
                          ),
                        )
                      else
                        Icon(
                          Icons.chevron_right_rounded,
                          color: Colors.white.withValues(alpha: 0.5),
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