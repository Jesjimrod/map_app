import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'questions_data.dart';
import 'results_screen.dart';

class QuizScreen extends StatefulWidget {
  final String? forcedVersion;
  const QuizScreen({super.key, this.forcedVersion});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  final Map<int, double> doorScores = {};
  late String _version;
  late List<Stelling> _stellingen;
  late ConfettiController _confettiController;
  late ConfettiController _bigConfettiController;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  String _achievementText = '';
  bool _showAchievement = false;
  double _dragOffset = 0;

  @override
  void initState() {
    super.initState();
    _version = widget.forcedVersion ??
        (DateTime.now().millisecondsSinceEpoch % 2 == 0 ? 'A' : 'B');    _stellingen = stellingen.where((s) => s.version == _version).toList();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));
    _bigConfettiController =
        ConfettiController(duration: const Duration(seconds: 6));
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );
    _fadeController.value = 1.0;
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _bigConfettiController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _showAchievementBanner(String text, {bool big = false}) {
    if (big) {
      _bigConfettiController.play();
    } else {
      _confettiController.play();
    }
    setState(() {
      _achievementText = text;
      _showAchievement = true;
    });
    Future.delayed(Duration(seconds: big ? 6 : 3), () {
      if (mounted) {
        setState(() => _showAchievement = false);
      }
    });
  }

  void _answer(bool eens) async {
    final stelling = _stellingen[currentIndex];
    for (final door in stelling.doors) {
      doorScores[door.door] =
          (doorScores[door.door] ?? 0) + (eens ? door.weight : -door.weight);
    }

    await _fadeController.reverse();

    final nextIndex = currentIndex + 1;
    setState(() {
      currentIndex = nextIndex;
      _dragOffset = 0;
    });

    await _fadeController.forward();

    if (nextIndex == 20) {
      _showAchievementBanner('🌱 Goed bezig! Halverwege!');
    } else if (nextIndex == 40) {
      _showAchievementBanner('🏆 Gelukt! Alle stellingen klaar!', big: true);
    }
  }

  Color get _swipeColor {
    if (_dragOffset > 20) {
      return Colors.green.withOpacity((_dragOffset / 150).clamp(0.0, 0.35));
    }
    if (_dragOffset < -20) {
      return Colors.red.withOpacity((-_dragOffset / 150).clamp(0.0, 0.35));
    }
    return Colors.transparent;
  }

  double get _rotation => (_dragOffset / 300).clamp(-0.2, 0.2);

  @override
  Widget build(BuildContext context) {
    if (currentIndex >= _stellingen.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(seconds: 4), () {
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => ResultsScreen(doorScores: doorScores, versionUsed: _version),              ),
            );
          }
        });
      });
      return Scaffold(
        backgroundColor: const Color(0xFF3A5757),
        body: Stack(
          children: [
            const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🏆', style: TextStyle(fontSize: 80)),
                  SizedBox(height: 24),
                  Text(
                    'Gelukt!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Je motivatieprofiel is klaar.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _bigConfettiController,
                blastDirectionality: BlastDirectionality.explosive,
                numberOfParticles: 80,
                emissionFrequency: 0.05,
                gravity: 0.2,
                colors: const [
                  Colors.white,
                  Color(0xFFFFD700),
                  Colors.orange,
                  Colors.pink,
                  Colors.purple,
                  Color(0xFF5C8080),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final stelling = _stellingen[currentIndex];
    final progress = currentIndex / _stellingen.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${currentIndex + 1} / ${_stellingen.length}',
                            style: const TextStyle(
                              color: Color(0xFF3A5757),
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            '${(progress * 100).toInt()}%',
                            style: const TextStyle(
                              color: Color(0xFF6B8080),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          backgroundColor: const Color(0xFFD0DEDE),
                          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFFCD00)),
                      ),
                      )],
                  ),
                ),
                const Spacer(),
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: GestureDetector(
                    onHorizontalDragUpdate: (details) {
                      setState(() => _dragOffset += details.delta.dx);
                    },
                    onHorizontalDragEnd: (details) {
                      if (details.primaryVelocity! > 300 ||
                          _dragOffset > 80) {
                        _answer(true);
                      } else if (details.primaryVelocity! < -300 ||
                          _dragOffset < -80) {
                        _answer(false);
                      } else {
                        setState(() => _dragOffset = 0);
                      }
                    },
                    child: Transform.translate(
                      offset: Offset(_dragOffset, 0),
                      child: Transform.rotate(
                        angle: _rotation,
                        child: Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 24),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 50),
                            width: double.infinity,
                            padding: const EdgeInsets.all(32),
                            decoration: BoxDecoration(
                              color: Color.alphaBlend(
                                  _swipeColor, Colors.white),
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 20,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF3A5757)
                                        .withOpacity(0.1),
                                    borderRadius:
                                    BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    'Stelling ${stelling.id}',
                                    style: const TextStyle(
                                      color: Color(0xFF3A5757),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  stelling.tekst,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    height: 1.5,
                                    color: Color(0xFF1A2E2E),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 32),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _answer(false),
                          child: Container(
                            height: 64,
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(16),
                              border:
                              Border.all(color: Colors.red.shade200),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.close,
                                    color: Colors.red.shade400, size: 24),
                                const SizedBox(width: 8),
                                Text(
                                  'Oneens',
                                  style: TextStyle(
                                    color: Colors.red.shade400,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _answer(true),
                          child: Container(
                            height: 64,
                            decoration: BoxDecoration(
                              color: Colors.green.shade50,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                  color: Colors.green.shade200),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.check,
                                    color: Colors.green.shade400,
                                    size: 24),
                                const SizedBox(width: 8),
                                Text(
                                  'Eens',
                                  style: TextStyle(
                                    color: Colors.green.shade400,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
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

          // CONFETTI NORMAL (pregunta 20)
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              numberOfParticles: 30,
              colors: const [
                Color(0xFF3A5757),
                Color(0xFF5C8080),
                Colors.white,
                Color(0xFFFFD700),
              ],
            ),
          ),

          // CONFETTI GRANDE (pregunta 40)
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _bigConfettiController,
              blastDirectionality: BlastDirectionality.explosive,
              numberOfParticles: 80,
              emissionFrequency: 0.05,
              gravity: 0.2,
              colors: const [
                Color(0xFF3A5757),
                Color(0xFF5C8080),
                Colors.white,
                Color(0xFFFFD700),
                Colors.orange,
                Colors.pink,
                Colors.purple,
              ],
            ),
          ),

          // BANNER DE LOGRO
          if (_showAchievement)
            Positioned(
              top: 60,
              left: 24,
              right: 24,
              child: AnimatedOpacity(
                opacity: _showAchievement ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3A5757),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    _achievementText,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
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