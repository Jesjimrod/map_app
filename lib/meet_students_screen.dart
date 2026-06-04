import 'package:flutter/material.dart';

class MeetStudentsScreen extends StatelessWidget {
  const MeetStudentsScreen({super.key});

  static const List<Map<String, String>> students = [
    {
      'name': 'Iris W.',
      'job': 'Fashion tailor',
      'quote': 'Eigenlijk verhalen vertellen door middel van kleding.',
      'image': 'assets/students/Iris_W.jpg',
      'article': '',
    },
    {
      'name': 'Lucas',
      'job': 'Metselaar',
      'quote': 'Het moet ook wel een beetje mooi zijn.',
      'image': 'assets/students/Lucas.jpg',
      'article': 'Lucas werkt hoog boven de grond op een steiger. "Het is belangrijk dat het er mooi uitziet. Mooi voor de klanten, maar ook omdat een netjes gemetselde muur een stukje reclame is." Lucas heeft een eigen handschrift ontwikkeld. Als hij langs een muur loopt, kan hij vaak zien of hij die zelf heeft gemetseld. "Ik ben kritisch op het afwerken. Als het heel strak en netjes is, ben ik er sowieso trots op."',
    },
    {
      'name': 'Thomas',
      'job': 'Meubelmaker',
      'quote': 'Je maakt echt mooie meubels… daarvoor doe je het.',
      'image': 'assets/students/Thomas.jpg',
      'article': '',
    },
    {
      'name': 'Hylke',
      'job': 'Lasser',
      'quote': 'Ik kijk altijd naar mijn las… wat kan beter… zo kun je steeds beter worden.',
      'image': 'assets/students/Hylke.jpg',
      'article': '',
    },
    {
      'name': 'Amber',
      'job': 'Specialist voertuigen en mobiele werktuigen',
      'quote': 'Als de trekker weer start, krijg ik een kick.',
      'image': 'assets/students/Amber.jpg',
      'article': 'Tussen een wirwar van kabels en slangen houdt Amber een klein, zwart kastje vast. "Elke storing is anders. Elektrische storingen zijn lastig, daar wil ik nog beter in worden." Amber werkt stap voor stap. "Zo kom ik erachter waar het probleem zit." Het mooiste moment: "Als ik iets helemaal uit elkaar haal, weer opbouw, en de trekker daarna weer start, krijg ik een kick. Dat is waar ik het voor doe."',
    },
    {
      'name': 'Edwin',
      'job': 'ICT system engineer',
      'quote': 'Je leert nooit uit.',
      'image': 'assets/students/Edwin.jpg',
      'article': '',
    },
    {
      'name': 'Lith',
      'job': 'Autospuiter',
      'quote': 'Als ik wakker word wil ik naar mijn werk gaan en wil niet stoppen.',
      'image': 'assets/students/Lith.jpg',
      'article': 'Lith Alobid staat voorovergebogen boven een carrosserie-onderdeel. "Het spuiten van auto\'s moet precies goed, anders zie je het meteen." Haast werkt niet voor Lith. "Als je haast hebt, gaat het altijd mis. Geduld is het belangrijkste wat ik heb geleerd." Als een auto mooi gespoten is, voelt Lith zich trots. "Heel veel mensen worden wakker en hebben geen zin om naar werk te gaan. Ik niet. Als ik wakker word wil ik juist naar mijn werk gaan."',
    },
    {
      'name': 'Klaas',
      'job': 'Lasser',
      'quote': 'Op een gegeven moment krijg je het gevoel.',
      'image': 'assets/students/Klaas.jpg',
      'article': '',
    },
    {
      'name': 'Jane',
      'job': 'Maatschappelijke zorg',
      'quote': 'Dat ik andere mensen kan helpen… dat maakt mij heel blij.',
      'image': 'assets/students/Jane.jpg',
      'article': '',
    },
    {
      'name': 'Gerrie',
      'job': 'Kapper',
      'quote': 'Mensen blij en zelfverzekerd weer de deur uit laten gaan.',
      'image': 'assets/students/Gerrie.jpg',
      'article': '',
    },
    {
      'name': 'Mara',
      'job': 'Verpleegkundige',
      'quote': 'Mijn werk geeft me rust.',
      'image': 'assets/students/Mara.jpg',
      'article': '"Sommige mensen kunnen niet meer goed voor zichzelf zorgen. Dat ik er dan voor hen kan zijn, geeft me voldoening." Mara krijgt regelmatig complimenten van patiënten. "Dat motiveert me enorm." Ze zegt: "Als ik hier ben, heb ik rust. Dan ben ik even weg van alles." Mara wil verder studeren richting geneeskunde. "Als arts kun je nog meer betekenen."',
    },
    {
      'name': 'Emma',
      'job': 'Zelfstandig werkend bakker',
      'quote': 'Soms ben ik acht uur bezig om iets te maken wat in een kwartier is opgegeten.',
      'image': 'assets/students/Emma.jpg',
      'article': '"Het belangrijkste is de temperatuur. Voor pure chocolade is dat 32 graden. Niet 31, niet 33." Emma werd geduldiger door haar opleiding. "Eerst wilde ik alles snel doen, maar nu neem ik er meer tijd voor." Veel mensen zien alleen het eindresultaat. "Soms ben ik acht uur bezig om iets te maken wat in een kwartier is opgegeten."',
    },
    {
      'name': 'Gwen',
      'job': 'Eventorganisatie',
      'quote': 'Goede voorbereiding is het grootste deel van het werk.',
      'image': 'assets/students/Gwen.jpg',
      'article': '',
    },
    {
      'name': 'Rhode',
      'job': 'Horeca',
      'quote': 'Mijn eigen wijnbar… dat is wel het doel.',
      'image': 'assets/students/Rhode.jpg',
      'article': '',
    },
    {
      'name': 'Selina',
      'job': 'Beveiliger',
      'quote': 'Rustig blijven… zo weinig mogelijk emoties tonen.',
      'image': 'assets/students/Selina.jpg',
      'article': '',
    },
    {
      'name': 'Thieme',
      'job': 'ICT',
      'quote': 'Trots voelt als een fijn gevoel in mijn buik.',
      'image': 'assets/students/Thieme.jpg',
      'article': '',
    },
    {
      'name': 'Iris B.',
      'job': 'Pedagogisch medewerker',
      'quote': 'Het allermooiste vind ik dat ik mezelf heb zien groeien.',
      'image': 'assets/students/Iris_B.jpg',
      'article': '',
    },
    {
      'name': 'Lydian',
      'job': 'Juridisch',
      'quote': 'Mijn uiteindelijke doel is om rechter te worden.',
      'image': 'assets/students/Lydian.jpg',
      'article': '',
    },
    {
      'name': 'Jeroen',
      'job': 'Laborant',
      'quote': 'Het kan heel erg gevaarlijk zijn.',
      'image': 'assets/students/Jeroen.jpg',
      'article': '',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3A5757),
        title: const Text(
          'Ontmoet de studenten',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF3A5757),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('🎓', style: TextStyle(fontSize: 40)),
                  SizedBox(height: 12),
                  Text(
                    'De studenten achter de stellingen',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Deze studenten deelden hun ervaringen en hielpen de stellingen vorm te geven.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ...students.map((student) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _StudentFlipCard(student: student),
            )),
          ],
        ),
      ),
    );
  }
}

class _StudentFlipCard extends StatefulWidget {
  final Map<String, String> student;
  const _StudentFlipCard({required this.student});

  @override
  State<_StudentFlipCard> createState() => _StudentFlipCardState();
}

class _StudentFlipCardState extends State<_StudentFlipCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isFront = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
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
    final hasArticle = widget.student['article']!.isNotEmpty;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final angle = _animation.value * 3.14159;
        final isFrontVisible = angle < 1.5708;
        return Transform(
          transform: Matrix4.rotationY(angle),
          alignment: Alignment.center,
          child: isFrontVisible
              ? _buildFront(hasArticle)
              : Transform(
            transform: Matrix4.rotationY(3.14159),
            alignment: Alignment.center,
            child: _buildBack(),
          ),
        );
      },
    );
  }

  Widget _buildFront(bool hasArticle) {
    return GestureDetector(
      onTap: hasArticle ? _flip : null,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(32),
              child: Image.asset(
                widget.student['image']!,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.student['name']!,
                    style: const TextStyle(
                      color: Color(0xFF1A2E2E),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    widget.student['job']!,
                    style: const TextStyle(
                      color: Color(0xFF6B8080),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '"${widget.student['quote']!}"',
                    style: const TextStyle(
                      color: Color(0xFF3A5757),
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (hasArticle)
              const Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: Color(0xFF3A5757),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildBack() {
    return GestureDetector(
      onTap: _flip,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF3A5757),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.student['name']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  '← Terug',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              widget.student['article']!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}