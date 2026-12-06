import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:confetti/confetti.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const KidsLearningApp());
}

class KidsLearningApp extends StatelessWidget {
  const KidsLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kids ABC & 123 Tracing & Phonics',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          primary: const Color(0xFFFF6B6B),
          secondary: const Color(0xFF4ECDC4),
        ),
        textTheme: GoogleFonts.fredokaTextTheme(
          Theme.of(context).textTheme,
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

// ==================== SPLASH SCREEN ====================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6C5CE7), Color(0xFFa29bfe), Color(0xFF74b9ff)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.child_care,
                    size: 80,
                    color: Color(0xFFFF6B6B),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Text(
                'ABC & 123 Fun',
                style: GoogleFonts.fredoka(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    const Shadow(
                      blurRadius: 10,
                      color: Colors.black26,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Tracing & Phonics Learning Game',
                style: GoogleFonts.fredoka(
                  fontSize: 18,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 60),
              // Required Attribution
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Developed by Rizwan Idrees for Aenan Rizwan',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.fredoka(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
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

// ==================== HOME SCREEN ====================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: Text(
          'Kids Learning Playground 🌟',
          style: GoogleFonts.fredoka(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFFFF6B6B),
        centerTitle: true,
        elevation: 4,
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(16),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                MenuCard(
                  title: 'Alphabets (A-Z)',
                  subtitle: 'Trace & Phonics',
                  icon: Icons.abc,
                  color: const Color(0xFF4ECDC4),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ItemListScreen(
                          title: 'Alphabets Tracing',
                          items: [
                            'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J',
                            'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T',
                            'U', 'V', 'W', 'X', 'Y', 'Z'
                          ],
                        ),
                      ),
                    );
                  },
                ),
                MenuCard(
                  title: 'Numbers (1-20)',
                  subtitle: 'Count & Trace',
                  icon: Icons.looks_one,
                  color: const Color(0xFFFFE66D),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ItemListScreen(
                          title: 'Numbers Tracing',
                          items: [
                            '1', '2', '3', '4', '5', '6', '7', '8', '9', '10',
                            '11', '12', '13', '14', '15', '16', '17', '18', '19', '20'
                          ],
                        ),
                      ),
                    );
                  },
                ),
                MenuCard(
                  title: 'Animals & Sounds',
                  subtitle: 'Phonics & Names',
                  icon: Icons.pets,
                  color: const Color(0xFF6C5CE7),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AnimalsScreen(),
                      ),
                    );
                  },
                ),
                MenuCard(
                  title: 'Fun Quiz',
                  subtitle: 'Test & Play',
                  icon: Icons.quiz,
                  color: const Color(0xFFFF8B94),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const QuizScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          // Footer Attribution
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Text(
              'Developed by Rizwan Idrees for Aenan Rizwan',
              textAlign: TextAlign.center,
              style: GoogleFonts.fredoka(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFFF6B6B),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const MenuCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 60, color: Colors.white),
            const SizedBox(height: 12),
            Text(
              title,
              style: GoogleFonts.fredoka(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: GoogleFonts.fredoka(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== ITEM LIST SCREEN (A-Z or 1-20) ====================
class ItemListScreen extends StatelessWidget {
  final String title;
  final List<String> items;

  const ItemListScreen({super.key, required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: Text(title, style: GoogleFonts.fredoka(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF4ECDC4),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TracingScreen(character: item),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF6B6B), Color(0xFFFF8B94)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  item,
                  style: GoogleFonts.fredoka(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==================== TRACING SCREEN ====================
class TracingScreen extends StatefulWidget {
  final String character;

  const TracingScreen({super.key, required this.character});

  @override
  State<TracingScreen> createState() => _TracingScreenState();
}

class _TracingScreenState extends State<TracingScreen> {
  late FlutterTts _flutterTts;
  late ConfettiController _confettiController;
  final List<Offset?> _points = [];
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _flutterTts = FlutterTts();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    _speakCharacter();
  }

  Future<void> _speakCharacter() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.speak(widget.character);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    _confettiController.dispose();
    super.dispose();
  }

  void _clearCanvas() {
    setState(() {
      _points.clear();
      _isCompleted = false;
    });
  }

  void _completeTracing() {
    if (!_isCompleted) {
      setState(() {
        _isCompleted = true;
      });
      _confettiController.play();
      _speakCharacter();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: Text('Trace: ${widget.character}', style: GoogleFonts.fredoka(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF6C5CE7),
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up),
            onPressed: _speakCharacter,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _clearCanvas,
          ),
        ],
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Follow the dots & trace with your finger!',
                style: GoogleFonts.fredoka(fontSize: 18, color: Colors.grey[700]),
              ),
              const SizedBox(height: 20),
              Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: const Color(0xFF6C5CE7), width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Background character guideline
                    Center(
                      child: Text(
                        widget.character,
                        style: GoogleFonts.fredoka(
                          fontSize: 200,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.withOpacity(0.25),
                        ),
                      ),
                    ),
                    // Drawing Canvas
                    GestureDetector(
                      onPanUpdate: (details) {
                        setState(() {
                          RenderBox renderBox = context.findRenderObject() as RenderBox;
                          // Local position approximation or relative offset
                          _points.add(details.localPosition);
                        });
                      },
                      onPanEnd: (details) {
                        _points.add(null);
                        _completeTracing();
                      },
                      child: CustomPaint(
                        painter: TracingPainter(points: _points),
                        size: const Size(320, 320),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              if (_isCompleted)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4ECDC4),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Great Job! 🎉',
                    style: GoogleFonts.fredoka(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirection: -3.14 / 2,
            maxBlastSpeed: 10,
            minBlastSpeed: 5,
            emissionFrequency: 0.05,
            numberOfParticles: 30,
            gravity: 0.2,
          ),
        ],
      ),
    );
  }
}

class TracingPainter extends CustomPainter {
  final List<Offset?> points;

  TracingPainter({required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = const Color(0xFFFF6B6B)
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true
      ..strokeWidth = 24.0;

    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != null && points[i + 1] != null) {
        canvas.drawLine(points[i]!, points[i + 1]!, paint);
      } else if (points[i] != null && points[i + 1] == null) {
        canvas.drawCircle(points[i]!, 12.0, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ==================== ANIMALS PHONICS SCREEN ====================
class AnimalsScreen extends StatefulWidget {
  const AnimalsScreen({super.key});

  @override
  State<AnimalsScreen> createState() => _AnimalsScreenState();
}

class _AnimalsScreenState extends State<AnimalsScreen> {
  late FlutterTts _flutterTts;

  final List<Map<String, String>> animals = [
    {'name': 'Cat', 'sound': 'Meow Meow', 'emoji': '🐱'},
    {'name': 'Dog', 'sound': 'Woof Woof', 'emoji': '🐶'},
    {'name': 'Cow', 'sound': 'Moo Moo', 'emoji': '🐮'},
    {'name': 'Lion', 'sound': 'Roar', 'emoji': '🦁'},
    {'name': 'Duck', 'sound': 'Quack Quack', 'emoji': '🦆'},
    {'name': 'Monkey', 'sound': 'Ooh Ooh', 'emoji': '🐵'},
  ];

  @override
  void initState() {
    super.initState();
    _flutterTts = FlutterTts();
  }

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: Text('Animals & Sounds 🦁', style: GoogleFonts.fredoka(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF6C5CE7),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: animals.length,
        itemBuilder: (context, index) {
          final animal = animals[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Text(animal['emoji']!, style: const TextStyle(fontSize: 48)),
              title: Text(
                animal['name']!,
                style: GoogleFonts.fredoka(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Sound: ${animal['sound']}',
                style: GoogleFonts.fredoka(fontSize: 16, color: Colors.grey[600]),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.volume_up, size: 32, color: Color(0xFFFF6B6B)),
                onPressed: () => _speak('${animal['name']} says ${animal['sound']}'),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==================== QUIZ SCREEN ====================
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _score = 0;
  int _currentIndex = 0;
  bool _answered = false;
  String _feedback = '';

  final List<Map<String, Object>> _questions = [
    {
      'question': 'Which letter comes after A?',
      'options': ['B', 'C', 'D'],
      'answer': 'B',
    },
    {
      'question': 'What sound does a Cat make?',
      'options': ['Woof', 'Meow', 'Moo'],
      'answer': 'Meow',
    },
    {
      'question': 'Which number comes after 9?',
      'options': ['8', '11', '10'],
      'answer': '10',
    },
  ];

  void _answerQuestion(String selectedOption) {
    setState(() {
      _answered = true;
      if (selectedOption == _questions[_currentIndex]['answer']) {
        _score++;
        _feedback = 'Correct! 🎉';
      } else {
        _feedback = 'Oops! Try next time.';
      }
    });

    Future.delayed(const Duration(seconds: 1500 ~/ 1000), () {
      if (mounted) {
        setState(() {
          _answered = false;
          if (_currentIndex < _questions.length - 1) {
            _currentIndex++;
          } else {
            _currentIndex = 0; // Loop or reset
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQ = _questions[_currentIndex];
    final options = currentQ['options'] as List<String>;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: Text('Fun Quiz 🧠', style: GoogleFonts.fredoka(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFFFF8B94),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Score: $_score',
              style: GoogleFonts.fredoka(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.grey[700]),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
                ],
              ),
              child: Text(
                currentQ['question'] as String,
                textAlign: TextAlign.center,
                style: GoogleFonts.fredoka(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 30),
            ...options.map((opt) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4ECDC4),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: _answered ? null : () => _answerQuestion(opt),
                      child: Text(
                        opt,
                        style: GoogleFonts.fredoka(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),
                )),
            if (_answered) ...[
              const SizedBox(height: 20),
              Text(
                _feedback,
                style: GoogleFonts.fredoka(fontSize: 22, fontWeight: FontWeight.bold, color: const Color(0xFFFF6B6B)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
