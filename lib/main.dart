import 'package:flutter/material.dart';
import 'quiz_screen.dart';
import 'splash_screen.dart';
import 'how_it_was_built_screen.dart';
import 'meet_students_screen.dart';
import 'meet_developers_screen.dart';

void main() {
  runApp(const MapApp());
}

class FirdaColors {
  static const primary = Color(0xFF3A5757);      // Leisteen groen
  static const blue = Color(0xFF95CDEA);         // Morgendauw blauw
  static const yellow = Color(0xFFFFCD00);       // Levendig geel
  static const grey = Color(0xFF7E9D95);         // Klei grijs
  static const jade = Color(0xFFBCCD02);         // Jade grijsgroen
  static const white = Color(0xFFFFFFFF);        // Wit
  static const dark = Color(0xFF3C3C80);         // Zowat zwart
  static const background = Color(0xFFF5F7F5);  // Background
  static const primaryLight = Color(0xFF5C8080); // Medium green
  static const textDark = Color(0xFF1A2E2E);
  static const textGrey = Color(0xFF6B8080);
}

class MapApp extends StatelessWidget {
  const MapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MAP - Motivatie App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: FirdaColors.primary,
          primary: FirdaColors.primary,
          background: FirdaColors.background,
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FirdaColors.primary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: Colors.white, size: 28),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      endDrawer: Drawer(
        backgroundColor: const Color(0xFFF5F7F5),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                color: FirdaColors.primary,
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MAP',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                      ),
                    ),
                    Text(
                      'Motivatie App',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _DrawerItem(
                icon: Icons.play_circle_outline,
                title: 'Begin de test',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const InstructionsScreen(),
                    ),
                  );
                },
              ),
              _DrawerItem(
                icon: Icons.history_edu,
                title: 'Hoe het is ontstaan',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const HowItWasBuiltScreen(),
                    ),
                  );
                },
              ),
              _DrawerItem(
                icon: Icons.people_outline,
                title: 'Ontmoet de studenten',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MeetStudentsScreen(),
                    ),
                  );
                },
              ),
              _DrawerItem(
                icon: Icons.code,
                title: 'Ontmoet de ontwikkelaars',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MeetDevelopersScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(flex: 2),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: FirdaColors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Firda Volwassenenonderwijs',
                  style: TextStyle(
                    color: FirdaColors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Ontdek wat jou\ndrijft.',
                style: TextStyle(
                  color: FirdaColors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Beantwoord 80 stellingen en ontdek welke studierichting bij jouw motivatie past.',
                style: TextStyle(
                  color: FirdaColors.white.withOpacity(0.8),
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
              const Spacer(flex: 3),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const InstructionsScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFCD00),
                    foregroundColor: const Color(0xFF3A5757),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Begin de test',
                    style: TextStyle(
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
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF3A5757)),
      title: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF1A2E2E),
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
    );
  }
}

class InstructionsScreen extends StatelessWidget {
  const InstructionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FirdaColors.background,
      appBar: AppBar(
        backgroundColor: FirdaColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: FirdaColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              const Text(
                'Hoe werkt het?',
                style: TextStyle(
                  color: FirdaColors.textDark,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              _InstructionRow(
                icon: Icons.swipe_right_alt,
                color: Colors.green,
                title: 'Swipe rechts',
                subtitle: 'Als je het eens bent met de stelling',
              ),
              const SizedBox(height: 20),
              _InstructionRow(
                icon: Icons.swipe_left_alt,
                color: Colors.red,
                title: 'Swipe links',
                subtitle: 'Als je het niet eens bent met de stelling',
              ),
              const SizedBox(height: 20),
              _InstructionRow(
                icon: Icons.help_outline,
                color: FirdaColors.primaryLight,
                title: 'Twijfel?',
                subtitle: 'Ga op je eerste gevoel af',
              ),
              const Spacer(flex: 2),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const QuizScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFCD00),
                    foregroundColor: const Color(0xFF3A5757),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Start!',
                    style: TextStyle(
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
    );
  }
}

class _InstructionRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  const _InstructionRow({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: FirdaColors.textDark,
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 14,
                color: FirdaColors.textGrey,
              ),
            ),
          ],
        ),
      ],
    );
  }
}