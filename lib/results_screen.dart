import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'quiz_screen.dart';
import 'how_it_was_built_screen.dart';
import 'meet_students_screen.dart';
import 'meet_developers_screen.dart';

class ResultsScreen extends StatelessWidget {
  final Map<int, double> doorScores;
  final String versionUsed;

  const ResultsScreen({super.key, required this.doorScores, required this.versionUsed});

  static const Map<int, String> doorNames = {
    1: 'Iets moois maken',
    2: 'Beter willen worden',
    3: 'Belichaamd weten',
    4: 'Betekenis voor anderen',
    5: 'Trots & erkenning',
    6: 'Rust, regie & kalmte',
    7: 'Orde, structuur & voorbereiding',
    8: 'Uitdaging & complexiteit',
    9: 'Persoonlijke groei',
    10: 'Toekomst & eigenaarschap',
    11: 'Verantwoordelijkheid & veiligheid',
    12: 'Taal & communicatie',
  };

  static const Map<int, List<Map<String, String>>> doorStudents = {
    1: [
      {'name': 'Iris W. (Fashion tailor)', 'quote': 'Eigenlijk verhalen vertellen door middel van kleding.', 'image': 'assets/students/Iris_W.jpg'},
      {'name': 'Lucas (Metselaar)', 'quote': 'Het moet ook wel een beetje mooi zijn.', 'image': 'assets/students/Lucas.jpg'},
      {'name': 'Thomas (Meubelmaker)', 'quote': 'Je maakt echt mooie meubels… daarvoor doe je het.', 'image': 'assets/students/Thomas.jpg'},
    ],
    2: [
      {'name': 'Hylke (Lasser)', 'quote': 'Ik kijk altijd naar mijn las… wat kan beter… zo kun je steeds beter worden.', 'image': 'assets/students/Hylke.jpg'},
      {'name': 'Amber (Montagetechniek)', 'quote': 'Daar moet ik nog beter in worden vind ik.', 'image': 'assets/students/Amber.jpg'},
      {'name': 'Edwin (ICT system engineer)', 'quote': 'Je leert nooit uit.', 'image': 'assets/students/Edwin.jpg'},
    ],
    3: [
      {'name': 'Hylke (Lasser)', 'quote': 'Dat is ervaring… en een beetje gevoel.', 'image': 'assets/students/Hylke.jpg'},
      {'name': 'Lith (Autospuiter)', 'quote': 'Je ziet of het goed gespoten is.', 'image': 'assets/students/Lith.jpg'},
      {'name': 'Klaas (Lasser)', 'quote': 'Op een gegeven moment krijg je het gevoel.', 'image': 'assets/students/Klaas.jpg'},
    ],
    4: [
      {'name': 'Jane (Maatschappelijke zorg)', 'quote': 'Dat ik andere mensen kan helpen… dat maakt mij heel blij.', 'image': 'assets/students/Jane.jpg'},
      {'name': 'Gerrie (Kapper)', 'quote': 'Mensen blij en zelfverzekerd weer de deur uit laten gaan.', 'image': 'assets/students/Gerrie.jpg'},
      {'name': 'Mara (Verpleegkundige)', 'quote': 'Het is heel leuk om mensen te helpen… dat ze dankjewel zeggen.', 'image': 'assets/students/Mara.jpg'},
    ],
    5: [
      {'name': 'Jane (Maatschappelijke zorg)', 'quote': 'Dat geeft een gevoel van trots als ik dat voor elkaar heb gekregen.', 'image': 'assets/students/Jane.jpg'},
      {'name': 'Amber (Montagetechniek)', 'quote': 'Yes, die hebben we weer… dan ben ik trots.', 'image': 'assets/students/Amber.jpg'},
      {'name': 'Thieme (ICT)', 'quote': 'Trots voelt als een fijn gevoel in mijn buik.', 'image': 'assets/students/Thieme.jpg'},
    ],
    6: [
      {'name': 'Selina (Beveiliger)', 'quote': 'Rustig blijven… zo weinig mogelijk emoties tonen.', 'image': 'assets/students/Selina.jpg'},
      {'name': 'Lith (Autospuiter)', 'quote': 'Je moet eerst denken en dan doen.', 'image': 'assets/students/Lith.jpg'},
      {'name': 'Gwen (Eventorganisatie)', 'quote': 'Ik ben vooral heel rustig… overzicht bewaren.', 'image': 'assets/students/Gwen.jpg'},
    ],
    7: [
      {'name': 'Thomas (Meubelmaker)', 'quote': 'Ordenen is heel belangrijk.', 'image': 'assets/students/Thomas.jpg'},
      {'name': 'Gwen (Eventorganisatie)', 'quote': 'Goede voorbereiding is het grootste deel van het werk.', 'image': 'assets/students/Gwen.jpg'},
      {'name': 'Thieme (ICT)', 'quote': 'Ik hou ervan om netjes en geordend te werken.', 'image': 'assets/students/Thieme.jpg'},
    ],
    8: [
      {'name': 'Iris W. (Fashion tailor)', 'quote': 'Ik maak het dan ook nog weer extra complex.', 'image': 'assets/students/Iris_W.jpg'},
      {'name': 'Hylke (Lasser)', 'quote': 'Moeilijk vind ik een belangrijke term.', 'image': 'assets/students/Hylke.jpg'},
      {'name': 'Lucas (Metselaar)', 'quote': 'Als het wat lastiger wordt… dat motiveert wel.', 'image': 'assets/students/Lucas.jpg'},
    ],
    9: [
      {'name': 'Jane (Maatschappelijke zorg)', 'quote': 'Ik zie dat ik daar heel erg in gegroeid ben.', 'image': 'assets/students/Jane.jpg'},
      {'name': 'Gerrie (Kapper)', 'quote': 'Ik ben ook wel zelfverzekerder geworden.', 'image': 'assets/students/Gerrie.jpg'},
      {'name': 'Iris B. (Pedagogisch medewerker)', 'quote': 'Het allermooiste vind ik dat ik mezelf heb zien groeien.', 'image': 'assets/students/Iris_B.jpg'},
    ],
    10: [
      {'name': 'Emma (Bakker)', 'quote': 'De droom is wel een eigen bedrijf.', 'image': 'assets/students/Emma.jpg'},
      {'name': 'Rhodé (Horeca)', 'quote': 'Mijn eigen wijnbar… dat is wel het doel.', 'image': 'assets/students/Rhode.jpg'},
      {'name': 'Lydian (Juridisch)', 'quote': 'Mijn uiteindelijke doel is om rechter te worden.', 'image': 'assets/students/Lydian.jpg'},
    ],
    11: [
      {'name': 'Hylke (Lasser)', 'quote': 'Dan weet je zeker dat hij sterk is.', 'image': 'assets/students/Hylke.jpg'},
      {'name': 'Jeroen (Laborant)', 'quote': 'Het kan heel erg gevaarlijk zijn.', 'image': 'assets/students/Jeroen.jpg'},
      {'name': 'Selina (Beveiliger)', 'quote': 'Wij zijn er om situaties op te lossen.', 'image': 'assets/students/Selina.jpg'},
    ],
    12: [
      {'name': 'Lydian (Juridisch)', 'quote': 'Mijn taak is om het juridisch vakje te vertalen naar begrijpelijke taal.', 'image': 'assets/students/Lydian.jpg'},
      {'name': 'Edwin (ICT)', 'quote': 'Het probleem is niet altijd wat mensen zeggen, maar wat ze bedoelen.', 'image': 'assets/students/Edwin.jpg'},
      {'name': 'Selina (Beveiliger)', 'quote': 'Het is belangrijk dat je vragen stelt en niet terug schreeuwt.', 'image': 'assets/students/Selina.jpg'},
    ],
  };

  List<MapEntry<int, double>> get topDoors {
    final sorted = doorScores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.take(3).toList();
  }

  @override
  Widget build(BuildContext context) {
    final doors = topDoors;
    final maxScore = doors.isNotEmpty ? doors.first.value : 1;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3A5757),
        elevation: 0,
        automaticallyImplyLeading: false,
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
                color: const Color(0xFF3A5757),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('MAP', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 4)),
                    Text('Motivatie App', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.home_outlined, color: Color(0xFF3A5757)),
                title: const Text('Terug naar home', style: TextStyle(color: Color(0xFF1A2E2E), fontSize: 16, fontWeight: FontWeight.w500)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
              ),
              ListTile(
                leading: const Icon(Icons.history_edu, color: Color(0xFF3A5757)),
                title: const Text('Hoe het is ontstaan', style: TextStyle(color: Color(0xFF1A2E2E), fontSize: 16, fontWeight: FontWeight.w500)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
                onTap: () {
                  Navigator.pop(context);
                  Future.delayed(const Duration(milliseconds: 300), () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const HowItWasBuiltScreen()));
                  });
                },
              ),
              ListTile(
                leading: const Icon(Icons.people_outline, color: Color(0xFF3A5757)),
                title: const Text('Ontmoet de studenten', style: TextStyle(color: Color(0xFF1A2E2E), fontSize: 16, fontWeight: FontWeight.w500)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
                onTap: () {
                  Navigator.pop(context);
                  Future.delayed(const Duration(milliseconds: 300), () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const MeetStudentsScreen()));
                  });
                },
              ),
              ListTile(
                leading: const Icon(Icons.code, color: Color(0xFF3A5757)),
                title: const Text('Ontmoet de ontwikkelaars', style: TextStyle(color: Color(0xFF1A2E2E), fontSize: 16, fontWeight: FontWeight.w500)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
                onTap: () {
                  Navigator.pop(context);
                  Future.delayed(const Duration(milliseconds: 300), () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const MeetDevelopersScreen()));
                  });
                },
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Text(
                'Jouw motivatieprofiel',
                style: TextStyle(color: Color(0xFF1A2E2E), fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Dit zijn de motivaties die het sterkst bij jou passen.',
                style: TextStyle(color: Color(0xFF6B8080), fontSize: 15, height: 1.5),
              ),
              const SizedBox(height: 32),
              const Text(
                'Jouw sterkste motivaties',
                style: TextStyle(color: Color(0xFF3A5757), fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ...doors.map((entry) {
                final pct = (entry.value / maxScore).clamp(0.0, 1.0);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                doorNames[entry.key] ?? 'Door ${entry.key}',
                                style: const TextStyle(color: Color(0xFF1A2E2E), fontSize: 15, fontWeight: FontWeight.w600),
                              ),
                            ),
                            Text(
                              '${(pct * 100).toInt()}%',
                              style: const TextStyle(color: Color(0xFF3A5757), fontSize: 14, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: pct,
                            minHeight: 8,
                            backgroundColor: const Color(0xFFD0DEDE),
                            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF3A5757)),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 32),
              ...doors.asMap().entries.map((entry) {
                final doorEntry = entry.value;
                final students = doorStudents[doorEntry.key] ?? [];
                return _StudentCarousel(
                  doorName: doorNames[doorEntry.key] ?? '',
                  students: students,
                );
              }),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF3A5757).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  'Dit profiel is geen selectie-instrument, maar een uitnodiging om te verkennen. Jij blijft altijd de eigenaar van je eigen keuze.',
                  style: TextStyle(color: Color(0xFF3A5757), fontSize: 13, height: 1.5, fontStyle: FontStyle.italic),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final doors = topDoors;
                    final doorTexts = doors.map((e) => '- ${doorNames[e.key] ?? ''}: ${((e.value / doors.first.value) * 100).toInt()}%').join('\n');
                    final subject = Uri.encodeComponent('Mijn motivatieprofiel - MAP App');
                    final body = Uri.encodeComponent('Hallo,\n\nHier zijn mijn motivatieresultaten:\n\n$doorTexts\n\nMet vriendelijke groet');
                    final uri = Uri.parse('mailto:?subject=$subject&body=$body');
                    if (await canLaunchUrl(uri)) await launchUrl(uri);
                  },
                  icon: const Icon(Icons.email_outlined),
                  label: const Text('Stuur resultaten per e-mail', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3A5757),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final prefs = await SharedPreferences.getInstance();
                    final doors = topDoors;
                    final doorTexts = doors.map((e) => '${doorNames[e.key] ?? ''}: ${((e.value / doors.first.value) * 100).toInt()}%').join(', ');
                    await prefs.setString('saved_results', doorTexts);
                    await prefs.setString('saved_date', DateTime.now().toString());
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('Resultaten opgeslagen! ✅'),
                          backgroundColor: const Color(0xFF3A5757),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Resultaten opslaan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF95CDEA),
                    foregroundColor: const Color(0xFF3A5757),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                  icon: const Icon(Icons.home_outlined),
                  label: const Text('Terug naar home', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF3A5757),
                    side: const BorderSide(color: Color(0xFF3A5757)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () {
                    final nextVersion = versionUsed == 'A' ? 'B' : 'A';
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => QuizScreen(forcedVersion: nextVersion)),
                          (route) => route.isFirst,
                    );
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Test opnieuw doen', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3A5757),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _StudentCarousel extends StatefulWidget {
  final String doorName;
  final List<Map<String, String>> students;

  const _StudentCarousel({required this.doorName, required this.students});

  @override
  State<_StudentCarousel> createState() => _StudentCarouselState();
}

class _StudentCarouselState extends State<_StudentCarousel> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Studenten met "${widget.doorName}"',
          style: const TextStyle(color: Color(0xFF3A5757), fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 220,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.students.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: _FlipCard(student: widget.students[index]),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.students.length,
                (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _currentPage == index ? 16 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: _currentPage == index ? const Color(0xFFFFCD00) : const Color(0xFFD0DEDE),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}

class _FlipCard extends StatefulWidget {
  final Map<String, String> student;
  const _FlipCard({required this.student});

  @override
  State<_FlipCard> createState() => _FlipCardState();
}

class _FlipCardState extends State<_FlipCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isFront = true;

  static const Map<String, String> articles = {
    'Lith (Autospuiter)': 'Lith Alobid staat voorovergebogen boven een carrosserie-onderdeel. "Het spuiten van auto\'s moet precies goed, anders zie je het meteen." Haast werkt niet voor Lith. "Als je haast hebt, gaat het altijd mis. Geduld is het belangrijkste wat ik heb geleerd." Als een auto mooi gespoten is, voelt Lith zich trots. "Heel veel mensen worden wakker en hebben geen zin om naar werk te gaan. Ik niet. Als ik wakker word wil ik juist naar mijn werk gaan."',
    'Mara (Verpleegkundige)': '"Sommige mensen kunnen niet meer goed voor zichzelf zorgen. Dat ik er dan voor hen kan zijn, geeft me voldoening." Mara krijgt regelmatig complimenten van patiënten. "Dat motiveert me enorm." Ze zegt: "Als ik hier ben, heb ik rust. Dan ben ik even weg van alles." Mara wil verder studeren richting geneeskunde. "Als arts kun je nog meer betekenen."',
    'Amber (Montagetechniek)': '"Elke storing is anders. Elektrische storingen zijn lastig, daar wil ik nog beter in worden." Amber werkt stap voor stap: "Zo kom ik erachter waar het probleem zit." Het mooiste moment? "Als ik iets helemaal uit elkaar haal, weer opbouw, en de trekker daarna weer start, krijg ik een kick. Dat is waar ik het voor doe."',
    'Lucas (Metselaar)': '"Het is belangrijk dat het er mooi uitziet. Mooi voor de klanten, maar ook omdat een netjes gemetselde muur een stukje reclame is." Lucas heeft een eigen handschrift ontwikkeld. "Als ik langs een muur loop, kan ik vaak zien of ik die zelf heb gemetseld." Hij is kritisch op het afwerken. "Als het heel strak en netjes is, ben ik er sowieso trots op."',
    'Emma (Bakker)': '"Het belangrijkste is de temperatuur. Voor pure chocolade is dat 32 graden. Niet 31, niet 33." Emma werd geduldiger door haar opleiding. "Eerst wilde ik alles snel doen, maar nu neem ik er meer tijd voor." Veel mensen zien alleen het eindresultaat. "Soms ben ik acht uur bezig om iets te maken wat in een kwartier is opgegeten."',
    'Cas (Ondernemer)': '"Ondernemen is je leven. Je bent er altijd mee bezig." Cas begon vroeg: "Toen ik acht was, stonden mijn zus en ik op vakantie al sieraden te verkopen op een kleedje." Zijn Sokkentocht-project ligt inmiddels in veertien winkels. "Je moet met mensen willen en durven praten, durven bellen. Dat kun je leren: door het gewoon te doen."',
    'Elisza (Stewardess)': '"Het mooiste van dit vak vind ik het werken met mensen." Elisza groeide door haar werk: "Vroeger was ik heel stil, verlegen en onzeker. Nu ben ik een stuk zelfverzekerder." Over haar vak: "Stewardess zijn is niet alleen eten rondbrengen. Ik ben ook een beetje politieagent, brandweervrouw en psycholoog."',
  };

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 500), vsync: this);
    _animation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flip() {
    if (_isFront) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    setState(() => _isFront = !_isFront);
  }

  @override
  Widget build(BuildContext context) {
    final student = widget.student;
    final articleText = articles[student['name']] ?? '';
    final hasArticle = articleText.isNotEmpty;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final angle = _animation.value * 3.14159;
        final isFrontVisible = angle < 1.5708;
        return Transform(
          transform: Matrix4.rotationY(angle),
          alignment: Alignment.center,
          child: isFrontVisible
              ? _buildFront(student, hasArticle)
              : Transform(
            transform: Matrix4.rotationY(3.14159),
            alignment: Alignment.center,
            child: _buildBack(articleText),
          ),
        );
      },
    );
  }

  Widget _buildFront(Map<String, String> student, bool hasArticle) {
    return GestureDetector(
      onTap: hasArticle ? _flip : null,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), bottomLeft: Radius.circular(20)),
              child: student['image']!.isNotEmpty
                  ? Image.asset(student['image']!, width: 120, height: 220, fit: BoxFit.cover)
                  : Container(
                width: 120, height: 220,
                color: const Color(0xFF3A5757).withOpacity(0.1),
                child: const Icon(Icons.person, color: Color(0xFF3A5757), size: 48),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(student['name']!, style: const TextStyle(color: Color(0xFF1A2E2E), fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: const Color(0xFFF5F7F5), borderRadius: BorderRadius.circular(12)),
                      child: Text('"${student['quote']!}"', style: const TextStyle(color: Color(0xFF3A5757), fontSize: 13, height: 1.5, fontStyle: FontStyle.italic)),
                    ),
                    if (hasArticle) ...[
                      const SizedBox(height: 8),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text('Lees meer →', style: TextStyle(color: Color(0xFF3A5757), fontSize: 12, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBack(String articleText) {
    return GestureDetector(
      onTap: _flip,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF3A5757),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Verhaal', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                Text('← Terug', style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: SingleChildScrollView(
                child: Text(articleText, style: const TextStyle(color: Colors.white, fontSize: 12, height: 1.6)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}