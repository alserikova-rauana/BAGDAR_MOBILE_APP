import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.info_outline, color: Colors.deepPurple),
            const SizedBox(width: 10),
            Text('Проект жайлы'),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildSectionTitle('Жоба мақсаты мен міндеті'),
            _buildSectionContent(
              'Бұл қосымша жастарға болашақ мамандықтарын таңдауда көмек көрсету мақсатында жасалған. '
              'Қосымша жастарды өз қызығушылықтары мен қабілеттеріне сәйкес болашақ мамандықтарын таңдауда '
              'көмектеседі. Кәсіби бағыт беру тесттері, кеңестер және материалдар ұсыну арқылы оларды дұрыс шешім '
              'қабылдауға бағыттайды. Бұл жоба болашақ мамандықты таңдауда шешім қабылдау процесін жеңілдетіп, '
              'жастардың өз қабілеттерін тиімді пайдалануға көмектеседі.',
              Icons.info_outline,
            ),

            _buildSectionTitle('Қандай мәселелерді шешуді көздейді?'),
            _buildSectionContent(
              'Бұл қосымша жастардың өз қызығушылықтары мен қабілеттеріне сәйкес мамандық таңдауына көмектеседі. '
              'Қосымша арқылы жастар түрлі мамандықтарды зерттеп, олар туралы толық ақпарат ала алады. Осылайша, '
              'олар өз болашақ жолын сенімді таңдай алады.',
              Icons.work_outline,
            ),

            _buildSectionTitle('Қандай аудиторияға бағытталған?'),
            _buildSectionContent(
              'Қосымша мектеп оқушылары мен студенттеріне арналған. Бұл жоба оларды өздерінің қызығушылықтары мен '
              'қабілеттеріне сәйкес мамандық таңдауға бағыттайды. Кәсіби бағыт беру процесінде жастарға көмек көрсетеді, '
              'оларды таңдаған мамандықтары бойынша кәсіби кеңес береді.',
              Icons.people_outline,
            ),

            _buildSectionTitle('Қосымша мүмкіндіктері мен ерекшеліктері'),
            _buildSectionContent(
              'Қосымшада кәсіби бағыт беру тесттері, мамандықтар туралы ақпарат, оқыту материалдары және мамандармен '
              'байланыс мүмкіндіктері бар. Бұл жастарға өздеріне ең қолайлы мамандықты таңдауға және оған қажетті білімді '
              'алуға көмектеседі.',
              Icons.lightbulb_outline,
            ),

            _buildSectionTitle('Жобаны кімдер жасады?'),
            _buildSectionContent(
              'Бұл жоба Жамбыл политехникалық жоғары колледжі студенті Альсерикова Рауана мен кәсіби бағыт беру мамандарының бірлескен жұмысымен жасалды. Жоба '
              'авторлары білім беру саласындағы мамандар, жастарды кәсіби бағыт беру бойынша кеңес берушілер мен IT '
              'сарапшыларынан тұрады.',
              Icons.person_outline,
            ),

            _buildSectionTitle('Тапсырыс немесе байланыс формасы'),
            _buildSectionContent(
              'Қосымшаға қатысты сұрақтарыңыз болса, әлеуметтік желілер арқылы бізбен байланыса аласыз. Біз әрқашан '
              'сізге көмек көрсетуге дайынбыз.',
              Icons.phone_in_talk,
            ),
            _buildSocialLinks(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0, bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple,
        ),
      ),
    );
  }

  Widget _buildSectionContent(String content, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.deepPurple, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              content,
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialLinks(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          icon: Icon(Icons.camera_alt, color: Colors.deepPurple),
          onPressed: () => _launchURL('https://www.instagram.com/alserikova__/#'),
        ),
        IconButton(
          icon: Icon(Icons.facebook, color: Colors.deepPurple),
          onPressed: () => _launchURL('https://www.facebook.com/'),
        ),
      ],
    );
  }

  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Сілтеме ашылмады: $url';
    }
  }
}
