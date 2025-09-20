import 'package:flutter/material.dart';

class TestQuestionsPage extends StatefulWidget {
  final String title;
  final String type;

  const TestQuestionsPage({required this.title, required this.type});

  @override
  _TestQuestionsPageState createState() => _TestQuestionsPageState();
}

class _TestQuestionsPageState extends State<TestQuestionsPage> {
  List<Map<String, dynamic>> questions = [];
  int currentIndex = 0;
  Map<String, String> answers = {};

  @override
  void initState() {
    super.initState();
    if (widget.type == 'career') {
      questions = careerQuestions;
    } else if (widget.type == 'logic') {
      questions = logicQuestions;
    } else if (widget.type == 'interest') {
      questions = interestQuestions;
    }
  }

  final List<Map<String, dynamic>> careerQuestions = [
    {
      'question': '1. Мен өзімнің кәсіби қызметімде келесіні қалаймын:',
      'options': [
        'A. Әртүрлі адамдармен сөйлесу',
        'B. Фильмдер түсіру, кітап жазу, сурет салу, сахнада өнер көрсету',
        'C. Есептеулермен айналысу, құжаттаманы жүргізу',
      ]
    },
    {
      'question': '2. Маған көбірек ұнайды:',
      'options': [
        'A. Адамдарға кеңес беру, көмектесу',
        'B. Поэзия немесе әңгіме жазу',
        'C. Кесте мен графиктер жасау',
      ]
    },
    {
      'question': '3. Еркін уақытымда мен:',
      'options': [
        'A. Достарыммен сөйлесіп, жаңа адамдармен танысамын',
        'B. Музыка тыңдаймын, сурет саламын',
        'C. Логикалық ойындар, жұмбақтар шешемін',
      ]
    },
    {
      'question': '4. Мен үшін маңызды:',
      'options': [
        'A. Адамдарға пайдалы болу',
        'B. Жаңа идеяларды жүзеге асыру',
        'C. Жүйелі және нақты жұмыс істеу',
      ]
    },
    {
      'question': '5. Мен өзімді елестетемін:',
      'options': [
        'A. Мұғалім немесе психолог ретінде',
        'B. Режиссер немесе дизайнер ретінде',
        'C. Бухгалтер немесе аналитик ретінде',
      ]
    },
    {
      'question': '6. Маған тапсырма берілсе, мен:',
      'options': [
        'A. Басқалармен бірлесіп шешуге тырысамын',
        'B. Ерекше тәсілмен, креативті жолмен шешемін',
        'C. Жоспар құрып, нақты тәртіппен орындаймын',
      ]
    },
    {
      'question': '7. Менің күшті жағым:',
      'options': [
        'A. Эмпатия, тыңдай білу',
        'B. Қиял мен идеялар',
        'C. Тәртіп пен логика',
      ]
    },
    {
      'question': '8. Мектепте/колледжде мені қызықтырады:',
      'options': [
        'A. Әлеуметтік пәндер',
        'B. Әдебиет, өнер пәндері',
        'C. Математика, информатика',
      ]
    },
    {
      'question': '9. Менің арман жұмысым:',
      'options': [
        'A. Психолог, әлеуметтік қызметкер',
        'B. Журналист, актер, иллюстратор',
        'C. Экономист, бағдарламашы',
      ]
    },
    {
      'question': '10. Командада мен:',
      'options': [
        'A. Ұйымдастырушы, үйлестіруші боламын',
        'B. Идея ұсынушы, шабыттандырушы боламын',
        'C. Талдаушы, жоспарлаушы боламын',
      ]
    },
    {
      'question': '11. Менің стилім:',
      'options': [
        'A. Қоғамдық белсенділік, адамдармен жұмыс',
        'B. Ерекшелік, даралық',
        'C. Ұқыптылық, дәлдік',
      ]
    },
    {
      'question': '12. Маған көбірек тән:',
      'options': [
        'A. Адамдарға көмектесу',
        'B. Жаңа нәрсе ойлап табу',
        'C. Мәліметтерді талдау',
      ]
    },
    {
      'question': '13. Мені шабыттандырады:',
      'options': [
        'A. Қоғамға пайда келтіру',
        'B. Өнер және шығармашылық',
        'C. Мәселені нақты шешу жолын табу',
      ]
    },
    {
      'question': '14. Маған жағымды:',
      'options': [
        'A. Презентация жасап, көпшілік алдында сөйлеу',
        'B. Қолөнермен, графикамен айналысу',
        'C. Құжаттармен, диаграммалармен жұмыс',
      ]
    },
    {
      'question': '15. Мен жиі таңдаймын:',
      'options': [
        'A. Волонтерлік, көмек көрсету',
        'B. Сценарий, өлең жазу',
        'C. Математикалық есептер',
      ]
    },
    {
      'question': '16. Мені қызықтырады:',
      'options': [
        'A. Психология, педагогика',
        'B. Сән, музыка, фотоөнер',
        'C. Банк ісі, IT',
      ]
    },
    {
      'question': '17. Маған қиын емес:',
      'options': [
        'A. Адамдармен тіл табысу',
        'B. Шығармашылықпен айналысу',
        'C. Анализ жасау',
      ]
    },
    {
      'question': '18. Менің болашақ жоспарымда:',
      'options': [
        'A. Адамдармен жұмыс істейтін мамандық',
        'B. Шығармашылық салада жетістікке жету',
        'C. Іскерлік, қаржылық салада жұмыс істеу',
      ]
    },
    {
      'question': '19. Жұмыс барысында мен:',
      'options': [
        'A. Коммуникацияға назар аударамын',
        'B. Эстетика мен стильге мән беремін',
        'C. Мәліметтермен дәл жұмыс істеуге тырысамын',
      ]
    },
    {
      'question': '20. Мені сипаттайтын сөз:',
      'options': [
        'A. Байланыс орната алатын',
        'B. Қиялшыл, креативті',
        'C. Жауапты, есепке берік',
      ]
    },
  ];

  final List<Map<String, dynamic>> logicQuestions = [
    {
      'question': 'Жаңа нәрселерді ойлап табу ұнай ма?',
      'options': ['A. Иә, өте ұнайды', 'B. Кейде ұнайды', 'C. Жоқ, ұнамайды']
    },
    {
      'question': 'Математикаға қызығасың ба?',
      'options': ['A. Иә', 'B. Сәл ғана', 'C. Жоқ']
    },
    {
      'question': 'Логикалық жұмбақтарды шешуді жақсы көресің бе?',
      'options': ['A. Иә, үнемі шешемін', 'B. Кейде ғана', 'C. Мүлде қызықпаймын']
    },
    {
      'question': 'Сандармен жұмыс істеу саған қиын ба?',
      'options': ['A. Жоқ, жеңіл', 'B. Кейде қиын', 'C. Иә, қиын']
    },
    {
      'question': 'Қадам-қадаммен жоспар құру ұнай ма?',
      'options': ['A. Иә, бұл маған тән', 'B. Әрдайым емес', 'C. Жоқ, ұнамайды']
    },
    {
      'question': 'Тапсырманы шешкенде логикаға сүйенесің бе?',
      'options': ['A. Иә, әрқашан', 'B. Ара-тұра', 'C. Жоқ, сезімге сүйенемін']
    },
    {
      'question': 'Қиын есептерді шешкенде қандай сезімдесің?',
      'options': ['A. Қызығамын', 'B. Көбінесе шаршаймын', 'C. Қашқақтаймын']
    },
    {
      'question': 'Проблеманы шешуде неге сүйенесің?',
      'options': ['A. Талдауға, логикаға', 'B. Басқалардың кеңесіне', 'C. Кездейсоқ шешімге']
    },
    {
      'question': 'Жүйелілік пен тәртіпке қалай қарайсың?',
      'options': ['A. Маңызды деп есептеймін', 'B. Кейде маңызды', 'C. Маңызды емес']
    },
    {
      'question': 'Сен үшін ең қызықты жұмыс:',
      'options': ['A. Анализ жасап, есеп шығару', 'B. Басқа біреуге көмектесу', 'C. Өнермен айналысу']
    },
  ];

  final List<Map<String, dynamic>> interestQuestions = [
    {
      'question': 'Сіз қандай кәсіпке қызығасыз?',
      'options': ['A. Мұғалім', 'B. Инженер', 'C. Дизайнер']
    },
    {
      'question': 'Сізге қай салада жұмыс ұнайды?',
      'options': ['A. Денсаулық сақтау', 'B. Ақпараттық технологиялар', 'C. Өнер']
    },
    {
      'question': 'Бос уақытыңызда немен айналысқанды ұнатасыз?',
      'options': ['A. Адамдармен сөйлесу', 'B. Жұмбақ шешу, құрастыру', 'C. Сурет салу немесе музыка тыңдау']
    },
    {
      'question': 'Сізді не шабыттандырады?',
      'options': ['A. Басқаларға көмектесу', 'B. Жаңа технологиялар', 'C. Шығармашылық жұмыс']
    },
    {
      'question': 'Қай пән сізге көбірек ұнайды?',
      'options': ['A. Биология немесе тарих', 'B. Математика немесе физика', 'C. Бейнелеу өнері немесе музыка']
    },
    {
      'question': 'Сіз өзіңізді қай ортада жайлы сезінесіз?',
      'options': ['A. Адамдармен тығыз байланыста', 'B. Құрылғылар мен мәліметтер арасында', 'C. Еркін шығармашылық ортада']
    },
    {
      'question': 'Сізге қай тапсырма ұнайды?',
      'options': ['A. Адамдармен әңгімелесу, кеңес беру', 'B. Жүйе орнату немесе есеп шығару', 'C. Жоба дизайнын жасау']
    },
    {
      'question': 'Сіз болашақта қай бағытта жұмыс істегіңіз келеді?',
      'options': ['A. Әлеуметтік сала', 'B. Техникалық сала', 'C. Шығармашылық сала']
    },
    {
      'question': 'Сіз қандай фильмдерді ұнатасыз?',
      'options': ['A. Адам тағдыры туралы', 'B. Ғылыми фантастика', 'C. Көркем, эстетикалық фильмдер']
    },
    {
      'question': 'Сізге тапсырманы орындау тәсілі қандай?',
      'options': ['A. Бірге талқылап шешу', 'B. Анализ жасап, нақты жоспарлау', 'C. Еркін оймен, креативті жолмен']
    },
  ];

  void answerQuestion(String answer) {
    String question = questions[currentIndex]['question'];
    answers[question] = answer;
    setState(() {
      currentIndex++;
    });
  }

  void showResult() {
    int a = answers.values.where((e) => e.startsWith('A')).length;
    int b = answers.values.where((e) => e.startsWith('B')).length;
    int c = answers.values.where((e) => e.startsWith('C')).length;

    String result = '';
    String imagePath = '';
    String recommendations = '';

    if (widget.type == 'career') {
      if (a > b && a > c) {
        result = ' Сіз адамдармен жұмыс істеуге бейімсіз. Қоғамға пайдалы болғыңыз келеді.';
        imagePath = 'assets/career_social.jpg';
        recommendations = '''
🧑‍🏫 Ұсынылатын мамандықтар:
- Педагогика
- Психология
- Әлеуметтану
- Мектепке дейінгі білім беру
- Логопедия
-т.б
🏫 Сізге осы Білім беру мекемелерін ұсынамыз:
- М.Х. Дулати атындағы Тараз университеті
- Абай атындағы Жамбыл гуманитарлық жоғары колледжі
''';
      } else if (b > a && b > c) {
        result = 'Сіз шығармашылық бағыттағы мамандықтарға бейімсіз: дизайнер, жазушы, т.б.';
        imagePath = 'assets/career_creative.jpg';
        recommendations = '''
🎭 Сіз қиялыңызға сенесіз, өнер мен шығармашылықты жақсы көресіз.

🎨 Ұсынылатын мамандықтар:
- Дизайн
- Сән және киім технологиясы
- Сахна өнері
- Графика және анимация
- Музыкалық білім

🏫 Білім беру мекемелері:
- Жамбыл политехникалық жоғары колледжі
- Абай атындағы Жамбыл гуманитарлық жоғары колледжі
- Тараз “Парасат” жоғары колледжі
- М.Х. Дулати атындағы Тараз университеті
''';
      } else {
        result = 'Сіз техникалық немесе аналитикалық бағыттағы мамандықтарға бейімсіз: инженер, IT маман, т.б.';
        imagePath = 'assets/career_logical.jpg';
        recommendations = '''
🧠 Сізде логикалық ойлау, техника мен технологияға қызығушылық бар.

💼 Ұсынылатын мамандықтар:
- Бағдарламалау
- Ақпараттық жүйелер
- Инженерия
- Робототехника
- Энергетика және телекоммуникация
- Химиялық технология

🏫 Білім беру мекемелері:
- Д.И. Менделеев атындағы Ресей химия-технологиялық университеті
- Шерхан Мұртаза атындағы Халықаралық Тараз университеті
- Қазақ ұлттық су шаруашылығы және ирригация университеті
- Жамбыл политехникалық жоғары колледжі
''';
      }
  } else if (widget.type == 'logic') {
  if (a >= 7) {
  result = 'Сіздің логикалық ойлау қабілетіңіз өте жақсы дамыған!';
  imagePath = 'assets/logic_high.jpg';
  } else if (b >= 5) {
  result = 'Сіздің логикалық ойлау қабілетіңіз орташа деңгейде. Оны әрі қарай дамытуға болады.';
  imagePath = 'assets/logic_medium.jpg';
  } else {
  result = 'Сіздің логикалық ойлау қабілетіңізді жақсарту қажет. Логикалық ойындар мен есептерге көбірек көңіл бөліңіз.';
  imagePath = 'assets/logic_low.jpg';
  }
  } else if (widget.type == 'interest') {
  if (a > b && a > c) {
  result = 'Сіз әлеуметтік салаларға қызығасыз. Сізге адамдармен жұмыс істеу, көмектесу, оқыту сияқты қызмет түрлері жақын. Мамандықтар: мұғалім, психолог, дәрігер.';
  imagePath = 'assets/interest_social.jpg';
  } else if (b > a && b > c) {
  result = 'Сіз техникалық салаларға қызығасыз. Сізге нақты есептер, құрылым, жүйелі жұмыс ұнайды. Мамандықтар: инженер, IT маман, аналитик.';
  imagePath = 'assets/interest_technical.jpg';
  } else if (c > a && c > b) {
  result = 'Сіз шығармашылық салаларға қызығасыз. Сізді өнер, креатив, жаңа идеялар қызықтырады. Мамандықтар: дизайнер, суретші, актер, музыкант.';
  imagePath = 'assets/interest_creative.jpg';
  } else {
  result = 'Сізде бірнеше салаға бірдей қызығушылық бар. Уақыт өте келе нақты бағытыңыз айқындалады.';
  imagePath = 'assets/interest_mixed.jpg';
  }
  }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Нәтиже'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (imagePath.isNotEmpty)
                Center(child: Image.asset(imagePath, height: 100, width: 100)),
              SizedBox(height: 10),
              Text(result, style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Text(recommendations),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Жабу'),
          ),
        ],
      ),
    );
  }

  Widget buildOptionButton(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple.shade100,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onPressed: () => answerQuestion(text),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(text, style: TextStyle(fontSize: 16)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(widget.title, style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: IconThemeData(color: Colors.black54),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: currentIndex < questions.length
            ? AnimatedSwitcher(
          duration: Duration(milliseconds: 300),
          child: Card(
            key: ValueKey(currentIndex),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: ListView(
                children: [
                  Text('Сұрақ ${currentIndex + 1} / ${questions.length}',
                      style: TextStyle(fontSize: 14, color: Colors.grey)),
                  SizedBox(height: 10),
                  Text(questions[currentIndex]['question'],
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 20),
                  ...questions[currentIndex]['options']
                      .map<Widget>((opt) => buildOptionButton(opt))
                      .toList(),
                ],
              ),
            ),
          ),
        )
            : Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.done_outline, size: 80, color: Colors.green),
              SizedBox(height: 20),
              Text('Тест аяқталды!', style: TextStyle(fontSize: 20)),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: showResult,
                child: Text('Нәтижені көру'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
