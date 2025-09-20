import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UniversityListPage extends StatefulWidget {
  const UniversityListPage({Key? key}) : super(key: key);

  @override
  _UniversityListPageState createState() => _UniversityListPageState();
}

class _UniversityListPageState extends State<UniversityListPage> {
  final List<Map<String, dynamic>> allUniversities = [
    {
      'name': 'М.Х. Дулати атындағы Тараз университеті',
      'image': 'assets/dulaty.jpeg',
      'largeImage': 'assets/dulaty_large.jpg',
      'description': 'Тараз қаласындағы жетекші университеттерінің бірі.',
      'address': 'Тараз қ., М.Х. Дулати көшесі, 1',
      'phone': '+7 727 123 45 67',
      'email': 'info@dulaty.kz',
      'socialMedia': {
        'facebook': 'https://www.facebook.com/DulatyUniversity/',
        'instagram': 'https://www.instagram.com/dulaty_university/',
      },
      'studentsCount': '10,000+',
      'details': '''
М.Х. Дулати атындағы Тараз университеті — бұл еліміздегі үлкен және танымал жоғары оқу орны. Университеттің басты бағыты - жоғары білім беру жүйесін жетілдіру, халықаралық стандарттарға сай мамандар даярлау.
''',
      'majors': [
        '6В01101 – Педагогика және психология',
        '6В02101 – Хореография',
        '6В01408 – Кәсіптік оқыту',
        '6В01501 – Математика',
        '6В01502 – Физика',
        '6В01503 – Информатика',
        '6В01504 – Химия',
        '6В01505 – Биология',
        '6В01506 – География',
        '6В01701 – Қазақ тілі мен әдебиеті',
        '6В01702 – Орыс тілі мен әдебиеті',
        '6В01703 – Ағылшын тілі',
        '6В01801 – Әлеуметтік педагогика және өзін-өзі тану',
        '6В01901 – Дефектология',
        '6В01201 – Мектепке дейінгі оқыту және тәрбиелеу',
        '6В01301 – Бастауышта оқытудың педагогикасы мен әдістемесі',
        '6В01601 – Тарих',
        '6В01602 – География – тарих',
        '6В01603 – Құқық негіздері және экономика',
        '6В04201 – Құқықтану',
        '6В04101 – Экономика',
        '6В04102 – Менеджмент',
        '6В04103 – Есеп және аудит',
        '6В04104 – Қаржы',
        '6В06101 – Ақпараттық жүйелер',
        '6В06102 – Бағдарламалық инженерия',
        '6В07101 – Құрылыс',
        '6В07301 – Су ресурстары және суды пайдалану',
        '6В07302 – Гидротехникалық құрылыс',
        '6В07303 – Геодезия және картография',
        '6В07201 – Химиялық технология',
        '6В07102 – Автоматтандыру және басқару',
        '6В11301 – Логистика (салалар бойынша)',
        '6В11101 – Туризм',
        '6В11401 – Қонақ үй және мейрамхана ісі',
        '6В07103 – Машина жасау',
        '6В07104 – Жылу энергетикасы',
        '6В07105 – Электроэнергетика',
        '6В07106 – Технологиялық машиналар және жабдықтар',
        '6В08101 – Агрономия',
        '6В08201 – Су шаруашылығы және мелиорация',
        '6В08301 – Орман ресурстары және орман шаруашылығы',
        '6В08401 – Мал шаруашылығы өнімдерін өндіру технологиясы',
        '6В08501 – Ауыл шаруашылығын энергиямен қамтамасыз ету',
        '6В07202 – Тоқыма материалдары технологиясы',
        '6В02201 – Тарих',
        '6В02301 – Аударма ісі',
        '6В03201 – Журналистика',
        '6В03101 – Психология',
        '6В03102 – Әлеуметтану',
        '6В03103 – Саясаттану',
        '6В03104 – Мәдениеттану',
        '6В04202 – Халықаралық құқық',
        '6В01704 – Кәсіптік оқыту (салалар бойынша)',
        '6В01705 – Музыкалық білім',
        '6В01706 – Дене шынықтыру және спорт',
        '6В01707 – Бейнелеу өнері және сызу',
        '7М01101 – Педагогика және психология (магистратура)',
        '7М01701 – Қазақ тілі мен әдебиеті (магистратура)',
        '7М01501 – Математика (магистратура)',
        '7М06101 – Ақпараттық жүйелер (магистратура)',
        '7М07301 – Су ресурстары және суды пайдалану (магистратура)',
        '7М07201 – Химиялық технология (магистратура)',
        '7М04101 – Экономика (магистратура)',
        '7М04102 – Менеджмент (магистратура)',
        '7М04201 – Құқықтану (магистратура)',
        '7М01105 – Білім берудегі менеджмент',
      ],

    },
    {
      'name': ' Д.И. Менделеев атындағы Ресей химия-технологиялық университеті',
      'image': 'assets/РХТУ_лого.jpg',
      'largeImage': 'assets/taraz_ped_large.jpeg',
      'description': ' Тараз қаласындағы алдыңғы қатарлы техникалық жоғары оқу орындарының бірі.',
      'address': 'Тараз қ., Әулие-Ата көшесі, 35',
      'phone': '+7 727 321 23 45',
      'email': 'info@dulaty.kz',
      'socialMedia': {
        'facebook': 'https://www.facebook.com/DulatyUniversity/',
        'instagram': 'https://www.instagram.com/dulaty_university/',
      },
      'studentsCount': '5,000+',
      'details': '''
Жергілікті оқу ордасы химия саласында ғылыми-технологиялық және өндірістік міндеттерді шешуге қабілетті халықаралық білім беру стандарттары деңгейінде мамандар мен ғылыми кадрларды даярлау міндетін жүзеге асырады. Химия және химиялық технология саласында іргелі және қолданбалы ғылыми зерттеулер жүргізуге ЖОО мүмкіндік бар.
''',
      'majors': [
        '6В07201-Химиялық технология',
        '6В07101-Мұнай өңдеу инженериясы',
        '6В07102-Биотехнология',
        '6В07103-Экологиялық инженерия',
        '6В07202-Полимерлер мен композициялық материалдар технологиясы',
        '6В07203-Химиялық инжиниринг',
        '6В07104-Мұнай және газ химиясы',
        '6В07105-Материалтану және жаңа материалдар технологиясы',
        '7М07201-Химиялық технология (магистратура)',
        '7М07101-Биотехнология (магистратура)',
        '7М07202-Материалтану және жаңа материалдар (магистратура)'
      ]
    },
    {
      'name': 'Шерхан Мұртаза атындағы Халықаралық Тараз университеті',
      'image': 'assets/tigu.jpeg',
      'largeImage': 'assets/tigu_large.jpeg',
      'description': 'Заманауи білім мен ғылым ордасы.',
      'address': 'Тараз қ., Төле би көшесі, 60',
      'phone': '+7 7262 45 67 89',
      'email': 'info@tigu.kz',
      'socialMedia': {
        'facebook': 'https://www.facebook.com/tigu.kz/',
        'instagram': 'https://www.instagram.com/tigu_university/',
      },
      'studentsCount': '3,500+',
      'details': '''
Шерхан Мұртаза атындағы Халықаралық Тараз университеті
🌏 Орталық Азиядағы үздік ЖОО
🏢 Ең жайлы, заманауи студенттер үйі

''',
      'majors': [
        '6B06101 – Информатика',
        '6B06102 – Есептеу техникасы және бағдарламалық қамтамасыз ету',
        '6B06103 – Ақпараттық жүйелер және технологиялар',
        '6B06104 – Компьютерлік инженерия',
        '6B06105 – Компьютерлік ғылымдар',
        '6B07501 – Стандарттау және сертификаттау (салалар бойынша)',
        '6B07503 – Стандарттау, сертификаттау және сапаны бақылау (салалар бойынша)',
        '6B07505 – Стандарттау және жобаларды басқару (салалар бойынша)'
      ]
    },

  {
  'name': 'Қазақ ұлттық су шаруашылығы және ирригация университеті',
  'image': 'assets/water.png',
  'largeImage': 'assets/tigu_large.jpeg',
  'description': 'Заманауи білім мен ғылым ордасы.',
  'address': 'Тараз қ., Төле би көшесі, 60',
  'phone': '+7 7262 45 67 89',
  'email': 'info@tigu.kz',
  'socialMedia': {
  'facebook': 'https://www.facebook.com/tigu.kz/',
  'instagram': 'https://www.instagram.com/tigu_university/',
  },
  'studentsCount': '3,500+',
  'details': '''
Жаңа дейгейде, заманауи технологиялармен қамтылған ЖОО «Су шаруашылығы және мелиорация», «Геодезия және картография», «Су шаруашылығындағы гидротехникалық құрылыс», «Сумен жабдықтаудың инженерлік жүйелері», «Су шаруашылығындағы инновациялық технологиялар» атты жаңа білім беру бағдарламаларымен жұмыс жасайтын болады..
''',
    'majors': [
      '6B07301 – Су ресурстары және суды пайдалану',
      '6B07302 – Гидрогеология және геоэкология',
      '6B07303 – Гидрология',
      '6B07304 – Гидротехникалық құрылыс',
      '6B07305 – Сумен жабдықтау және су бұру',
      '6B07306 – Су шаруашылығы және мелиорация',
      '6B07307 – Геодезия және картография',
      '6B07308 – Су шаруашылығындағы инновациялық технологиялар',
      '6B07309 – Су шаруашылығындағы технологиялық процестерді автоматтандыру және басқару',
      '6B07310 – Гидротехникалық мелиорация',
      '6B07311 – Су шаруашылығы экономикасы',
      '6B07312 – Су шаруашылығын механикаландыру',
      '6B07313 – Су дипломатиясы',
      '7M07301 – Су ресурстары және суды пайдалану (магистратура)',
      '7M07302 – Гидрогеология және геоэкология (магистратура)',
      '7M07303 – Гидрология (магистратура)',
      '7M07304 – Гидротехникалық құрылыс (магистратура)',
      '7M07305 – Сумен жабдықтау және су бұру (магистратура)',
      '7M07306 – Су шаруашылығы және мелиорация (магистратура)',
      '7M07307 – Геодезия және картография (магистратура)',
      '7M07308 – Су шаруашылығындағы инновациялық технологиялар (магистратура)',
      '7M07309 – Су шаруашылығындағы технологиялық процестерді автоматтандыру және басқару (магистратура)',
      '7M07310 – Гидротехникалық мелиорация (магистратура)',
      '7M07311 – Су шаруашылығы экономикасы (магистратура)',
      '7M07312 – Су шаруашылығын механикаландыру (магистратура)',
      '7M07313 – Су дипломатиясы (магистратура)'
    ]
  },
  ];

  String searchQuery = '';
  List<Map<String, dynamic>> filteredUniversities = [];

  @override
  void initState() {
    super.initState();
    filteredUniversities = allUniversities;
  }

  void updateSearch(String query) {
    setState(() {
      searchQuery = query.toLowerCase();
      filteredUniversities =
          allUniversities
              .where(
                (university) =>
                    university['name'].toLowerCase().contains(searchQuery),
              )
              .toList();
    });
  }

  Future<void> _launchURL(String url) async {
    Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(top: 15.0),
          child: Row(
            children: [
              Icon(Icons.school, color: Colors.deepPurple),
              const SizedBox(width: 10),
              Text(
                'Жоғары оқу орындары',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Іздеу (ЖОО атауы)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: updateSearch,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: filteredUniversities.length,
                itemBuilder: (context, index) {
                  var university = filteredUniversities[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ClipOval(
                            child: Image.asset(
                              university['image'],
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              university['name'],
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        university['description'],
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder:
                                (context) => AlertDialog(
                                  title: Text(university['name']),
                                  content: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Image.asset(university['largeImage']),
                                        const SizedBox(height: 10),
                                        Text(
                                          'Мекенжай: ${university['address']}',
                                        ),
                                        Text('Телефон: ${university['phone']}'),
                                        Text(
                                          'Эл. пошта: ${university['email']}',
                                        ),
                                        Text(
                                          'Студенттер саны: ${university['studentsCount']}',
                                        ),
                                        const SizedBox(height: 10),
                                        Text(
                                          'Әлеуметтік желілер:',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            IconButton(
                                              icon: Icon(Icons.facebook),
                                              onPressed:
                                                  () => _launchURL(
                                                    university['socialMedia']['facebook'],
                                                  ),
                                            ),
                                            IconButton(
                                              icon: Icon(Icons.camera_alt),
                                              onPressed:
                                                  () => _launchURL(
                                                    university['socialMedia']['instagram'],
                                                  ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 10),
                                        Text(university['details']),
                                        const SizedBox(height: 10),
                                        if (university['majors'] != null)
                                          ExpansionTile(
                                            title: Text(
                                              'Мамандықтар тізімі',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            children: List<Widget>.from(
                                              university['majors'].map<Widget>(
                                                (major) => ListTile(
                                                  leading: Icon(
                                                    Icons.arrow_right_outlined,
                                                  ),
                                                  title: Text(major),
                                                ),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed:
                                          () => Navigator.of(context).pop(),
                                      child: Text('Жабу'),
                                    ),
                                  ],
                                ),
                          );
                        },
                        child: Text(
                          'Толық ақпарат',
                          style: TextStyle(
                            color: Colors.deepPurple,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
