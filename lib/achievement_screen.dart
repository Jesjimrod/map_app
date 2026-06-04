import 'package:flutter/material.dart';

class AchievementScreen extends StatefulWidget {
  final int preguntasRespondidas;
  final VoidCallback onContinue;

  const AchievementScreen({
    super.key,
    required this.preguntasRespondidas,
    required this.onContinue,
  });

  @override
  State<AchievementScreen> createState() => _AchievementScreenState();
}

class _AchievementScreenState extends State<AchievementScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _emoji {
    if (widget.preguntasRespondidas == 20) return '🌱';
    if (widget.preguntasRespondidas == 50) return '🔥';
    return '🏆';
  }

  String get _titel {
    if (widget.preguntasRespondidas == 20) return 'Goed bezig!';
    if (widget.preguntasRespondidas == 50) return 'Halverwege!';
    return 'Gelukt!';
  }

  String get _subtitel {
    if (widget.preguntasRespondidas == 20) {
      return 'Je hebt 20 stellingen beantwoord.\nNog 60 te gaan — je bent er al aardig in!';
    }
    if (widget.preguntasRespondidas == 50) {
      return 'Precies de helft! Je motivatieprofiel\nwordt al zichtbaar. Ga door!';
    }
    return 'Je hebt alle 80 stellingen beantwoord.\nJe motivatieprofiel is klaar!';
  }

  String get _knopTekst {
    if (widget.preguntasRespondidas == 80) return 'Bekijk mijn profiel';
    return 'Verder gaan';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3A5757),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Text(
                    _emoji,
                    style: const TextStyle(fontSize: 80),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  _titel,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  _subtitel,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 18,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 32),
                // Barra de progreso
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: widget.preguntasRespondidas / 80,
                    minHeight: 10,
                    backgroundColor: Colors.white.withOpacity(0.2),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.white),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${widget.preguntasRespondidas} / 80 stellingen',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                  ),
                ),
                const Spacer(flex: 3),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: widget.onContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF3A5757),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      _knopTekst,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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