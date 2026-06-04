class DoorScore {
  final int door;
  final double weight;
  const DoorScore(this.door, this.weight);
}

class Stelling {
  final int id;
  final String tekst;
  final List<DoorScore> doors;
  final String version; // 'A' o 'B'
  const Stelling({
    required this.id,
    required this.tekst,
    required this.doors,
    required this.version,
  });
}

const List<Stelling> stellingen = [
  // VERSION A (40 preguntas)
  Stelling(id: 1, version: 'A', tekst: 'Ik wil dat wat ik maak er netjes, kloppend en verzorgd uitziet.', doors: [DoorScore(1, 1.0), DoorScore(5, 0.4)]),
  Stelling(id: 2, version: 'A', tekst: 'Als iets slordig is afgewerkt, voelt het voor mij niet af.', doors: [DoorScore(1, 1.0)]),
  Stelling(id: 3, version: 'A', tekst: 'Ook als niemand kijkt, wil ik dat mijn werk mooi is.', doors: [DoorScore(1, 1.0), DoorScore(11, 0.4)]),
  Stelling(id: 7, version: 'A', tekst: 'Ik word gemotiveerd door het gevoel dat ik vooruitga in wat ik kan.', doors: [DoorScore(2, 1.0)]),
  Stelling(id: 8, version: 'A', tekst: 'Ik vind het niet erg om ergens lang over te doen als ik er beter van word.', doors: [DoorScore(2, 1.0), DoorScore(6, 0.4)]),
  Stelling(id: 9, version: 'A', tekst: 'Fouten maken hoort voor mij bij leren.', doors: [DoorScore(2, 1.0), DoorScore(9, 0.4)]),
  Stelling(id: 13, version: 'A', tekst: 'Ik voel vaak aan of iets goed is, voordat ik het kan uitleggen.', doors: [DoorScore(3, 1.0)]),
  Stelling(id: 14, version: 'A', tekst: 'Ik vertrouw op ervaring en gevoel, niet alleen op theorie.', doors: [DoorScore(3, 1.0), DoorScore(2, 0.4)]),
  Stelling(id: 15, version: 'A', tekst: 'Door veel te doen snap ik dingen beter dan door veel te lezen.', doors: [DoorScore(3, 1.0)]),
  Stelling(id: 19, version: 'A', tekst: 'Werk is voor mij pas zinvol als het iets betekent voor iemand anders.', doors: [DoorScore(4, 1.0)]),
  Stelling(id: 20, version: 'A', tekst: 'Ik krijg energie van mensen helpen of ondersteunen.', doors: [DoorScore(4, 1.0)]),
  Stelling(id: 21, version: 'A', tekst: 'Ik vind het belangrijk om rekening te houden met hoe mijn werk voor anderen uitpakt.', doors: [DoorScore(4, 1.0), DoorScore(11, 0.4)]),
  Stelling(id: 25, version: 'A', tekst: 'Ik wil trots kunnen zijn op wat ik heb gedaan.', doors: [DoorScore(5, 1.0)]),
  Stelling(id: 26, version: 'A', tekst: 'Waardering motiveert mij om het nog beter te doen.', doors: [DoorScore(5, 1.0), DoorScore(2, 0.4)]),
  Stelling(id: 27, version: 'A', tekst: 'Als iemand ziet dat ik moeite heb gedaan, geeft dat energie.', doors: [DoorScore(5, 1.0)]),
  Stelling(id: 31, version: 'A', tekst: 'Ik functioneer beter als ik rustig kan werken.', doors: [DoorScore(6, 1.0)]),
  Stelling(id: 32, version: 'A', tekst: 'In spannende situaties probeer ik eerst kalm te blijven.', doors: [DoorScore(6, 1.0), DoorScore(11, 0.4)]),
  Stelling(id: 33, version: 'A', tekst: 'Als ik overzicht heb, voel ik me zekerder.', doors: [DoorScore(6, 1.0), DoorScore(7, 0.4)]),
  Stelling(id: 37, version: 'A', tekst: 'Ik werk liever met een plan dan dat ik zomaar begin.', doors: [DoorScore(7, 1.0)]),
  Stelling(id: 38, version: 'A', tekst: 'Voorbereiden is voor mij een belangrijk deel van goed werk.', doors: [DoorScore(7, 1.0), DoorScore(6, 0.4)]),
  Stelling(id: 39, version: 'A', tekst: 'Structuur helpt mij om fouten te voorkomen.', doors: [DoorScore(7, 1.0), DoorScore(11, 0.4)]),
  Stelling(id: 43, version: 'A', tekst: 'Makkelijk werk verveelt me snel.', doors: [DoorScore(8, 1.0)]),
  Stelling(id: 44, version: 'A', tekst: 'Ik ga juist aan als iets ingewikkeld is.', doors: [DoorScore(8, 1.0)]),
  Stelling(id: 45, version: 'A', tekst: 'Ik zie problemen liever als puzzels dan als obstakels.', doors: [DoorScore(8, 1.0), DoorScore(2, 0.4)]),
  Stelling(id: 49, version: 'A', tekst: 'Wat ik doe op school of werk verandert mij als persoon.', doors: [DoorScore(9, 1.0)]),
  Stelling(id: 50, version: 'A', tekst: 'Ik leer door ervaringen ook mijn grenzen kennen.', doors: [DoorScore(9, 1.0)]),
  Stelling(id: 51, version: 'A', tekst: 'Door te werken ontwikkel ik eigenschappen zoals geduld of doorzettingsvermogen.', doors: [DoorScore(9, 1.0), DoorScore(2, 0.4)]),
  Stelling(id: 55, version: 'A', tekst: 'Ik denk vaak na over wat voor mens ik later wil zijn.', doors: [DoorScore(10, 1.0)]),
  Stelling(id: 56, version: 'A', tekst: 'Wat ik leer moet ergens toe leiden in mijn toekomst.', doors: [DoorScore(10, 1.0)]),
  Stelling(id: 57, version: 'A', tekst: 'Ik heb behoefte aan een doel om naartoe te werken.', doors: [DoorScore(10, 1.0), DoorScore(2, 0.4)]),
  Stelling(id: 61, version: 'A', tekst: 'Ik neem mijn verantwoordelijkheid serieus.', doors: [DoorScore(11, 1.0)]),
  Stelling(id: 62, version: 'A', tekst: 'Ik wil weten dat wat ik doe veilig en betrouwbaar is.', doors: [DoorScore(11, 1.0)]),
  Stelling(id: 63, version: 'A', tekst: 'Kleine fouten kunnen grote gevolgen hebben – daar ben ik me van bewust.', doors: [DoorScore(11, 1.0)]),
  Stelling(id: 67, version: 'A', tekst: 'Ik vind het belangrijk om dingen zo uit te leggen dat anderen het begrijpen.', doors: [DoorScore(12, 1.0)]),
  Stelling(id: 68, version: 'A', tekst: 'Luisteren is voor mij net zo belangrijk als praten.', doors: [DoorScore(12, 1.0), DoorScore(4, 0.4)]),
  Stelling(id: 73, version: 'A', tekst: 'Ik wil iets van mezelf kwijt kunnen in wat ik doe.', doors: [DoorScore(1, 1.0), DoorScore(9, 0.4)]),
  Stelling(id: 75, version: 'A', tekst: 'Ik krijg energie van dingen bedenken of uitproberen.', doors: [DoorScore(8, 1.0), DoorScore(1, 0.4)]),
  Stelling(id: 76, version: 'A', tekst: 'Ik vind het belangrijk dat werk past bij wie ik ben.', doors: [DoorScore(9, 1.0)]),
  Stelling(id: 79, version: 'A', tekst: 'Soms vind ik iets gewoon leuk, los van resultaat of beloning.', doors: [DoorScore(9, 1.0), DoorScore(2, 0.4)]),
  Stelling(id: 80, version: 'A', tekst: 'Als werk voelt als iets wat bij me past, kost het minder energie.', doors: [DoorScore(9, 1.0), DoorScore(10, 0.4)]),

  // VERSION B (40 preguntas)
  Stelling(id: 4, version: 'B', tekst: 'Voor mij zit kwaliteit vaak in de kleine details.', doors: [DoorScore(1, 1.0), DoorScore(2, 0.4)]),
  Stelling(id: 5, version: 'B', tekst: 'Ik kan me ergeren aan werk dat "net goed genoeg" wordt gevonden.', doors: [DoorScore(1, 1.0), DoorScore(8, 0.4)]),
  Stelling(id: 6, version: 'B', tekst: 'Mooi werk maken voelt voor mij als een vorm van respect.', doors: [DoorScore(1, 1.0), DoorScore(4, 0.4)]),
  Stelling(id: 10, version: 'B', tekst: 'Ik vergelijk mezelf liever met wie ik gisteren was dan met anderen.', doors: [DoorScore(2, 1.0), DoorScore(10, 0.4)]),
  Stelling(id: 11, version: 'B', tekst: 'Ik wil mijn lat steeds iets hoger leggen.', doors: [DoorScore(2, 1.0), DoorScore(8, 0.4)]),
  Stelling(id: 12, version: 'B', tekst: 'Het idee dat je "nooit uitgeleerd bent" spreekt mij aan.', doors: [DoorScore(2, 1.0)]),
  Stelling(id: 16, version: 'B', tekst: 'Soms weet ik dat iets klopt, zonder precies te weten waarom.', doors: [DoorScore(3, 1.0), DoorScore(6, 0.4)]),
  Stelling(id: 17, version: 'B', tekst: 'Ik leer het meest als ik met mijn hoofd én lichaam bezig ben.', doors: [DoorScore(3, 1.0), DoorScore(2, 0.4)]),
  Stelling(id: 18, version: 'B', tekst: 'Routine in doen geeft mij vertrouwen.', doors: [DoorScore(3, 1.0), DoorScore(7, 0.4)]),
  Stelling(id: 22, version: 'B', tekst: 'Dankbaarheid of opluchting van anderen raakt mij.', doors: [DoorScore(4, 1.0), DoorScore(5, 0.4)]),
  Stelling(id: 23, version: 'B', tekst: 'Ik vind het fijn om er voor iemand te kunnen zijn.', doors: [DoorScore(4, 1.0)]),
  Stelling(id: 24, version: 'B', tekst: 'Samen iets goed doen is belangrijker dan individueel scoren.', doors: [DoorScore(4, 1.0), DoorScore(9, 0.4)]),
  Stelling(id: 28, version: 'B', tekst: 'Ik werk harder als ik het gevoel heb dat mijn inzet ertoe doet.', doors: [DoorScore(5, 1.0), DoorScore(10, 0.4)]),
  Stelling(id: 29, version: 'B', tekst: 'Erkenning helpt mij te zien dat ik gegroeid ben.', doors: [DoorScore(5, 1.0), DoorScore(2, 0.4)]),
  Stelling(id: 30, version: 'B', tekst: 'Goed werk voelt goed vanbinnen, los van cijfers of punten.', doors: [DoorScore(5, 1.0), DoorScore(9, 0.4)]),
  Stelling(id: 34, version: 'B', tekst: 'Haast maakt mijn werk meestal slechter.', doors: [DoorScore(6, 1.0)]),
  Stelling(id: 35, version: 'B', tekst: 'Ik wil leren om met druk of stress om te gaan.', doors: [DoorScore(6, 1.0), DoorScore(9, 0.4)]),
  Stelling(id: 36, version: 'B', tekst: 'Rust uitstralen voelt voor mij als professioneel gedrag.', doors: [DoorScore(6, 1.0), DoorScore(4, 0.4)]),
  Stelling(id: 40, version: 'B', tekst: 'Ik krijg rust in mijn hoofd door overzicht te creëren.', doors: [DoorScore(7, 1.0), DoorScore(6, 0.4)]),
  Stelling(id: 41, version: 'B', tekst: 'Rommel of chaos leidt mij af.', doors: [DoorScore(7, 1.0)]),
  Stelling(id: 42, version: 'B', tekst: 'Ik vind het fijn als dingen logisch en duidelijk zijn opgebouwd.', doors: [DoorScore(7, 1.0), DoorScore(3, 0.4)]),
  Stelling(id: 46, version: 'B', tekst: 'Moeilijke taken geven mij meer voldoening dan simpele.', doors: [DoorScore(8, 1.0), DoorScore(5, 0.4)]),
  Stelling(id: 47, version: 'B', tekst: 'Ik leer het meest van dingen die niet meteen lukken.', doors: [DoorScore(8, 1.0), DoorScore(2, 0.4)]),
  Stelling(id: 48, version: 'B', tekst: 'Ik word gemotiveerd door verantwoordelijkheid krijgen.', doors: [DoorScore(8, 1.0), DoorScore(11, 0.4)]),
  Stelling(id: 52, version: 'B', tekst: 'Ik durf steeds beter voor mezelf te staan.', doors: [DoorScore(9, 1.0), DoorScore(4, 0.4)]),
  Stelling(id: 53, version: 'B', tekst: 'Ik leer omgaan met feedback, ook als dat soms lastig is.', doors: [DoorScore(9, 1.0), DoorScore(5, 0.4)]),
  Stelling(id: 54, version: 'B', tekst: 'Werk mag mij uitdagen om te groeien als mens.', doors: [DoorScore(9, 1.0)]),
  Stelling(id: 58, version: 'B', tekst: 'Ik kan me voorstellen hoe mijn toekomst er ongeveer uit zou kunnen zien.', doors: [DoorScore(10, 1.0)]),
  Stelling(id: 59, version: 'B', tekst: 'Ambitie betekent voor mij niet alleen succes, maar ook ergens voor staan.', doors: [DoorScore(10, 1.0), DoorScore(9, 0.4)]),
  Stelling(id: 60, version: 'B', tekst: 'Ik wil het gevoel hebben dat ik regie heb over mijn eigen pad.', doors: [DoorScore(10, 1.0)]),
  Stelling(id: 64, version: 'B', tekst: 'Ik vind het belangrijk om zorgvuldig om te gaan met anderen.', doors: [DoorScore(11, 1.0), DoorScore(4, 0.4)]),
  Stelling(id: 65, version: 'B', tekst: 'Betrouwbaar zijn is voor mij een kernwaarde.', doors: [DoorScore(11, 1.0)]),
  Stelling(id: 66, version: 'B', tekst: 'Goed werk betekent ook: geen onnodige risico\'s nemen.', doors: [DoorScore(11, 1.0), DoorScore(6, 0.4)]),
  Stelling(id: 69, version: 'B', tekst: 'Ik pas mijn manier van praten aan aan wie ik voor me heb.', doors: [DoorScore(12, 1.0)]),
  Stelling(id: 70, version: 'B', tekst: 'Goede communicatie voorkomt veel problemen.', doors: [DoorScore(12, 1.0), DoorScore(11, 0.4)]),
  Stelling(id: 71, version: 'B', tekst: 'Ik heb oog voor wat iemand écht bedoelt, niet alleen wat iemand zegt.', doors: [DoorScore(12, 1.0), DoorScore(3, 0.4)]),
  Stelling(id: 72, version: 'B', tekst: 'Met woorden kun je veel goed of juist fout doen.', doors: [DoorScore(12, 1.0)]),
  Stelling(id: 74, version: 'B', tekst: 'Creativiteit betekent voor mij niet per se kunst, maar eigenheid.', doors: [DoorScore(9, 1.0), DoorScore(1, 0.4)]),
  Stelling(id: 77, version: 'B', tekst: 'Ik wil niet hetzelfde doen als iedereen, maar mijn eigen manier vinden.', doors: [DoorScore(9, 1.0), DoorScore(10, 0.4)]),
  Stelling(id: 78, version: 'B', tekst: 'Expressie voelt voor mij als vrijheid.', doors: [DoorScore(9, 1.0)]),
];

const Map<int, String> doorNames = {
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