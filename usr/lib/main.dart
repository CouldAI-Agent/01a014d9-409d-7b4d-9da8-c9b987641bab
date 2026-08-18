import 'package:flutter/material.dart';

void main() {
  runApp(const DuaSabahApp());
}

class DuaSabahApp extends StatelessWidget {
  const DuaSabahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dua-e-Sabah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: const Color(0xFFD4AF37), // Gold accent
          primary: const Color(0xFFD4AF37),
          surface: const Color(0xFF1E293B),
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/dua': (context) => const DuaScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F172A), Color(0xFF020617)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                const Text(
                  'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
                  style: TextStyle(
                    fontSize: 28,
                    fontFamily: 'Amiri', // Assumes a serif fallback on web/desktop
                    color: Color(0xFFD4AF37),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                const Text(
                  'دعائے صباح',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Dua-e-Sabah',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white70,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'یا علی علیہ السلام مدد',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFD4AF37),
                  ),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/dua'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD4AF37),
                    foregroundColor: const Color(0xFF020617),
                    padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Read Dua',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Verse {
  final String arabic;
  final String urdu;
  final String english;

  const Verse({
    required this.arabic,
    required this.urdu,
    required this.english,
  });
}

class DuaScreen extends StatelessWidget {
  const DuaScreen({super.key});

  final List<Verse> verses = const [
    Verse(
      arabic: 'اللَّهُمَّ يَا مَنْ دَلَعَ لِسَانَ الصَّبَاحِ بِنُطْقِ تَبَلُّجِهِ',
      urdu: 'اے معبود! اے وہ جس نے صبح کی زبان کو اس کی روشنی کے بیان سے نکالا',
      english: 'O Allah, O He Who extended the morning\'s tongue in the speech of its dawning',
    ),
    Verse(
      arabic: 'وَسَرَّحَ قِطَعَ اللَّيْلِ الْمُظْلِمِ بِغَيَاهِبِ تَلَجْلُجِهِ',
      urdu: 'اور تاریک رات کے ٹکڑوں کو اس کی اندھیریوں کی گہرائیوں سے روانہ کیا',
      english: 'And dispatched the fragments of the dark night into the gloom of its stammering',
    ),
    Verse(
      arabic: 'وَأَتْقَنَ صُنْعَ الْفَلَكِ الدَّوَّارِ فِي مَقَادِيرِ تَبَرُّجِهِ',
      urdu: 'اور گردش کرتے ہوئے آسمان کی ساخت کو اس کے برجوں کے اندازوں میں محکم بنایا',
      english: 'And made firm the structure of the turning heavens in the measures of its display',
    ),
    Verse(
      arabic: 'وَشَعْشَعَ ضِيَاءَ الشَّمْسِ بِنُورِ تَأَجُّجِهِ',
      urdu: 'اور سورج کی روشنی کو اس کی چمک کی تابانی سے روشن کیا',
      english: 'And radiated the light of the sun with the illumination of its blazing',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('دعائے صباح', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFF0F172A),
        surfaceTintColor: Colors.transparent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: verses.length,
        itemBuilder: (context, index) {
          final verse = verses[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 24),
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            color: const Color(0xFF1E293B),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    verse.arabic,
                    style: const TextStyle(
                      fontSize: 28,
                      color: Color(0xFFD4AF37),
                      height: 1.8,
                    ),
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                  ),
                  const Divider(color: Colors.white12, height: 32),
                  Text(
                    verse.urdu,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    verse.english,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                      height: 1.5,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
