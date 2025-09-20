import 'package:flutter/material.dart';
import 'test_question_page.dart';

class TestsPage extends StatelessWidget {
  final List<Map<String, dynamic>> tests = [
    // Тегін тесттер
    {
      'title': 'Логикалық тест',
      'description': 'Логикалық ойлау қабілетін анықтауға арналған тест...',
      'image': 'assets/logic.png',
      'type': 'logic',
      'paid': false,
    },
    {
      'title': 'Кәсіби бейімділік сауалнамасы',
      'description': 'Саған қай сала жақын екенін анықтаймыз...',
      'image': 'assets/career.png',
      'type': 'career',
      'paid': false,
    },
    {
      'title': 'Қызығушылық картасы',
      'description': 'Қызығушылығыңды білуге көмектеседі...',
      'image': 'assets/interest.png',
      'type': 'interest',
      'paid': false,
    },
    // Ақылы тесттер
    {
      'title': 'Күрделі логика',
      'description': 'Терең логикалық сұрақтардан тұратын ақылы тест.',
      'image': 'assets/complex_logic.png',
      'type': 'complex_logic',
      'paid': true,
    },
    {
      'title': 'Мамандыққа бағытталған тест',
      'description': 'Мамандық таңдауға арналған ақылы сауалнама.',
      'image': 'assets/professional.png',
      'type': 'professional',
      'paid': true,
    },
    {
      'title': 'IQ тест',
      'description': 'IQ деңгейіңді анықтауға арналған тест...',
      'image': 'assets/iq.png',
      'type': 'iq',
      'isPaid': true,
    },
    {
      'title': 'Жалпы білім тесті',
      'description': 'Жалпы білім деңгейіңді анықтайтын тест...',
      'image': 'assets/general_knowledge.png',
      'type': 'general_knowledge',
      'paid': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: false,
        title: Row(
          children: [
            Icon(Icons.quiz, color: Colors.deepPurple),
            SizedBox(width: 8),
            Text(
              'Тесттер',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.white,
      body: ListView.builder(
        itemCount: tests.length,
        itemBuilder: (context, index) {
          final test = tests[index];
          final isPaid = test['paid'] ?? false;
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 2,
            child: ListTile(
              contentPadding: EdgeInsets.all(12),
              leading: CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage(test['image']),
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      test['title'],
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ),
                  if (isPaid)
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.credit_card, size: 16, color: Colors.black),
                          SizedBox(width: 4),
                          Text(
                            'Ақылы',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              subtitle: Text(
                test['description'],
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: ElevatedButton(
                onPressed: () {
                  if (isPaid) {
                    // Ақылы тестті сатып алу логикасы осы жерде болады
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text('Ақылы тест'),
                        content: Text('Бұл тест ақылы. Сатып алу үшін арнайы бөлімге өтіңіз.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('Жабу'),
                          ),
                        ],
                      ),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TestQuestionsPage(
                          title: test['title'],
                          type: test['type'],
                        ),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  'Өту',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
