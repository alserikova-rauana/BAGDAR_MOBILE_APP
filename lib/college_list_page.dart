import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CollegeListPage extends StatefulWidget {
  const CollegeListPage({Key? key}) : super(key: key);

  @override
  _CollegeListPageState createState() => _CollegeListPageState();
}

class _CollegeListPageState extends State<CollegeListPage> {
  final List<Map<String, dynamic>> allColleges = [
    {
      'name': 'Жамбыл Политехникалық Жоғары Колледжі',
      'image': 'assets/college1.jpg',
      'largeImage': 'assets/college1_large.jpeg',
      'description':
      'Техникалық және кәсіптік білім беру саласындағы жетекші колледж. Әр түрлі мамандықтар бойынша білім береді.',
      'address': 'Тараз, Қазақстан',
      'phone': '+7 727 123 45 67',
      'email': 'info@jpcollege.kz',
      'socialMedia': {
        'facebook': 'https://www.facebook.com/jpvk.taraz/?locale=ru_RU',
        'instagram': 'https://www.instagram.com/zhambyl.polytech/',
        'tiktok': 'https://www.tiktok.com/@zhambyl.polytech1',
      },
      'studentsCount': '4,000+',
      'specialties': [
        '06120100 Еептеу техникасы және ақпараттық желілер',
        '06140100 Ақпараттық қауіпсіздік жүйелері',
        '06130100 Бағдарламалық қамтамасыз ету',
        '02110300 Графикалық және мультимедиялық дизайн',
        '02120200 Киім дизайн',
        '04110100 Учет және аудит',
        '07130100 Электрмен қамтамасыз ету',
        '07130400 Мұнай мен газды қайта өңдеу технологиясы',
        '07310100 Архитектура',
        '07151100 Машина жасау',
        '07150300 Токарлық іс',
        '07130100 Электр жабдықтары',
        '07140900 Радиотехника,электроника және телекоммуникация',
        '07150500 Дәнекерлеу ісі',
        '07140500 Цифрлық техника',
      ],
      'details': '''
Жамбыл Политехникалық Колледжі - еліміздің жетекші техникалық білім беру орталығы. Колледжде әртүрлі мамандықтар бойынша жоғары сапалы білім беріледі.
''',
    },
    {
      'name': 'Тараз-Болашақ Жоғары Медициналық Колледжі',
      'image': 'assets/college3.png',
      'largeImage': 'assets/college3_large.jpeg',
      'description':
      'Орта буынды медицина қызметкерлерін даярлайтын ірі оқу орны. 8 білім беру бағдарламасы бойынша оқытады.',
      'address': 'Тараз қаласы,\nПушкин көшесі, 57',
      'phone': '+7 (7262) 43-16-58',
      'email': 'info@tarazbolashak.kz',
      'socialMedia': {
        'facebook': 'https://www.facebook.com/tarazbolashak',
        'instagram': 'https://www.instagram.com/taraz_bolashak/',
      },
      'studentsCount': '1,800+',
      'specialties': [
        'Емдеу ісі (Фельдшер)',
        'Акушерлік іс (Акушер)',
        'Мейіргер ісі (Жалпы практикадағы мейіргер)',
        'Мейіргер ісі (Қолданбалы бакалавр)',
        'Лабораториялық диагностика (Медициналық зертханашы)',
        'Гигиена және эпидемиология (Гигиенист-эпидемиолог)',
        'Фармация (Фармацевт)',
      ],
      'details': '''
«Тараз-Болашақ» жоғары медициналық колледжі — Қазақстанның оңтүстік аймағындағы орта буынды медицина қызметкерлерін даярлайтын ірі оқу орны. Колледжде 8 білім беру бағдарламасы бойынша оқыту жүргізіледі.''',
    },
    {
      'name': 'Тараз-Ғасыр Колледжі',
      'image': 'assets/college2.jpg',
      'largeImage': 'assets/college2_large.png',
      'description':
      '21 жылдық тарихы бар колледж. Мемлекеттік үлгідегі диплом береді және өзіндік гранттар мен жеңілдіктер ұсынады.',
      'address': 'Тараз, Қазақстан',
      'phone': '+7 727 321 23 45',
      'email': 'info@tgcollege.kz',
      'socialMedia': {
        'facebook':
        'https://www.facebook.com/p/%D0%A2%D0%B0%D1%80%D0%B0%D0%B7-%D2%93%D0%B0%D1%81%D1%8B%D1%80-100086559233708/?locale=ga_IE',
        'instagram': 'https://www.instagram.com/taraz_gasyr_college/',
      },
      'studentsCount': '3,000+',
      'specialties': ['Ақпараттық технологиялар', 'Құрылыс', 'Электротехника'],
      'details': '''
Тараз-Ғасыр Колледжі еліміздің білім беру саласында белсенді жұмыс істейтін оқу орны. Мұнда кәсіби мамандар мен гранттар беріледі.
''',
    },
  ];

  String searchQuery = '';
  List<Map<String, dynamic>> filteredColleges = [];

  final Color mainColor = Colors.deepPurple;

  @override
  void initState() {
    super.initState();
    filteredColleges = allColleges;
  }

  void updateSearch(String query) {
    setState(() {
      searchQuery = query.toLowerCase();
      filteredColleges = allColleges.where((college) {
        return college['name'].toLowerCase().contains(searchQuery);
      }).toList();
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        iconTheme: IconThemeData(color: mainColor),
        titleTextStyle: TextStyle(
          color: mainColor,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
        title: Row(
          children: [
            Icon(Icons.school, color: mainColor),
            SizedBox(width: 10),
            Text('Колледждер тізімі',style: TextStyle(color: Colors.black),),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            TextField(
              style: TextStyle(fontSize: 16, color: Colors.black87),
              decoration: InputDecoration(
                hintText: 'Колледж атауын енгізіңіз',
                prefixIcon: Icon(Icons.search, color: mainColor),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: mainColor, width: 2),
                    borderRadius: BorderRadius.circular(15)),
              ),
              onChanged: updateSearch,
            ),
            SizedBox(height: 20),
            Expanded(
              child: filteredColleges.isEmpty
                  ? Center(
                child: Text(
                  'Колледж табылмады',
                  style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                ),
              )
                  : ListView.builder(
                itemCount: filteredColleges.length,
                itemBuilder: (context, index) {
                  var college = filteredColleges[index];
                  return Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: Image.asset(
                                  college['image'],
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: Text(
                                  college['name'],
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey[800]),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Text(
                            college['description'],
                            style: TextStyle(
                                fontSize: 16, color: Colors.grey[800]),
                          ),
                          SizedBox(height: 15),
                          Align(
                            alignment: Alignment.centerRight,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: mainColor,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 30, vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) =>
                                      _collegeDetailsDialog(college),
                                );
                              },
                              child: Text(
                                'Толық ақпарат',
                                style: TextStyle(
                                  color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600),

                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _collegeDetailsDialog(Map<String, dynamic> college) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      insetPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: SingleChildScrollView(
        child: Padding(
          padding:
          const EdgeInsets.only(top: 20, bottom: 10, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  college['largeImage'],
                  fit: BoxFit.cover,
                  height: 180,
                  width: double.infinity,
                ),
              ),
              SizedBox(height: 15),
              Text(
                college['name'],
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey[800],
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Divider(color: Colors.grey, thickness: 2, height: 25),
              _infoRow(Icons.location_on, 'Мекенжай:', college['address']),
              SizedBox(height: 10),
              _infoRow(Icons.phone, 'Телефон:', college['phone']),
              SizedBox(height: 10),
              _infoRow(Icons.email, 'Email:', college['email']),
              SizedBox(height: 10),
              Text(
                'Студенттер саны: ${college['studentsCount']}',
                style: TextStyle(
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w600,
                    fontSize: 16),
              ),
              SizedBox(height: 20),
              Text(
                'Әлеуметтік желілер',
                style: TextStyle(
                    color: Colors.grey[800],
                    fontWeight: FontWeight.bold,
                    fontSize: 18),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  if (college['socialMedia']['facebook'] != null)
                    IconButton(
                      icon: Icon(Icons.facebook, color: mainColor),
                      iconSize: 30,
                      onPressed: () =>
                          _launchURL(college['socialMedia']['facebook']),
                    ),
                  if (college['socialMedia']['instagram'] != null)
                    IconButton(
                      icon: Icon(Icons.camera_alt, color: mainColor),
                      iconSize: 30,
                      onPressed: () =>
                          _launchURL(college['socialMedia']['instagram']),
                    ),
                  if (college['socialMedia']['tiktok'] != null)
                    IconButton(
                      icon: Icon(Icons.music_note, color: mainColor),
                      iconSize: 30,
                      onPressed: () =>
                          _launchURL(college['socialMedia']['tiktok']),
                    ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                'Толық мәлімет',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.grey[800]),
              ),
              SizedBox(height: 8),
              Text(
                college['details'],
                style: TextStyle(fontSize: 16, color: Colors.grey[800]),
              ),
              SizedBox(height: 20),
              Text(
                'Мамандықтар тізімі',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.grey[800]),
              ),
              SizedBox(height: 10),
              ...college['specialties'].map<Widget>((spec) => Container(
                margin: EdgeInsets.symmetric(vertical: 6),
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                decoration: BoxDecoration(
                  color: mainColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                  border:
                  Border.all(color: mainColor.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.check_circle,
                        color: mainColor, size: 22),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        spec,
                        style: TextStyle(
                            fontSize: 16, color: mainColor),
                      ),
                    )
                  ],
                ),
              )),
              SizedBox(height: 15),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: mainColor,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    'Жабу',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: mainColor),
        SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
              fontWeight: FontWeight.bold, color: Colors.grey[700], fontSize: 16),
        ),
        SizedBox(width: 5),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 16, color: Colors.grey[900]),
          ),
        ),
      ],
    );
  }
}
