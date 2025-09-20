import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProforientatorsPage extends StatelessWidget {
  const ProforientatorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> proforientators = [
      {
        'name': 'Гүлжан Исмаилова',
        'position': 'Кеңесші',
        'experience': '16 жыл тәжірибе',
        'location': 'Жамбыл политехникалық жоғары колледжі',
        'phone': '77479490914',
        'quote': 'Өз жолыңды бірге табайық!',
        'photo': 'assets/gulzhan.png',
        'whatsapp': 'https://wa.me/77479490914',
        'rating': '4.9',
        'paid': 'false',
      },
      {
        'name': 'Ернар Сейдахметұлы',
        'position': 'Кәсіби бағыт кеңесшісі',
        'experience': '7 жыл тәжірибе',
        'location': 'Жас маман орталығы',
        'phone': '+77024567890',
        'quote': 'Қабілетіңе сай жолды бірге табайық!',
        'photo': '',
        'whatsapp': 'https://wa.me/77024567890',
        'rating': '4.6',
        'paid': 'true',
      },
      {
        'name': 'Айнұр Мұратқызы',
        'position': 'Педагог-психолог',
        'experience': '5 жыл тәжірибе',
        'location': 'Психология орталығы',
        'phone': '+77037775588',
        'quote': 'Мамандық таңдауда өзіңе сен!',
        'photo': '',
        'whatsapp': 'https://wa.me/77037775588',
        'rating': '4.8',
        'paid': 'true',
      },
      {
        'name': 'Серік Айтмұратов',
        'position': 'Кәсіптік кеңесші',
        'experience': '8 жыл тәжірибе',
        'location': 'Кәсіпкерлік академиясы',
        'phone': '+77049881234',
        'quote': 'Таңдауың – болашағың!',
        'photo': '',
        'whatsapp': 'https://wa.me/77049881234',
        'rating': '4.7',
        'paid': 'false',
      },
      {
        'name': 'Айгүл Нұртайқызы',
        'position': 'Профориентатор',
        'experience': '4 жыл тәжірибе',
        'location': 'Кеңес беру орталығы',
        'phone': '+77056667788',
        'quote': 'Сенімді қадаммен болашаққа!',
        'photo': '',
        'whatsapp': 'https://wa.me/77056667788',
        'rating': '4.5',
        'paid': 'true',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Row(
          children: [
            Icon(Icons.person, color: Colors.deepPurple),
            const SizedBox(width: 10),
            Text(
              'Кәсіптік бағдар беру',
              style: TextStyle(
                color: Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: proforientators.length,
        itemBuilder: (context, index) {
          final prof = proforientators[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      prof['photo']!.isNotEmpty
                          ? CircleAvatar(
                        radius: 40,
                        child: Icon(Icons.person, size: 40),
                        backgroundColor: Colors.grey[300],
                      )
                          : CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.grey[300],
                        child: Icon(Icons.person, size: 40),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              prof['name'] ?? '',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${prof['position']} • ${prof['experience']}',
                              style: TextStyle(color: Colors.deepPurple),
                            ),
                            const SizedBox(height: 4),
                            Text('📍 ${prof['location']}'),
                            Text('📞 ${prof['phone']}'),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Colors.orange,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(prof['rating'] ?? ''),
                              ],
                            ),
                            if (prof['paid'] == 'true')
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  '💳 Ақылы қызмет',
                                  style: TextStyle(
                                    color: Colors.redAccent,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '💬 "${prof['quote']}"',
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        icon: Icon(Icons.chat, color: Colors.green),
                        onPressed: () async {
                          final uri = Uri.parse(prof['whatsapp']!);
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(
                              uri,
                              mode: LaunchMode.externalApplication,
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('WhatsApp ашылмады')),
                            );
                          }
                        },
                      ),
                      const SizedBox(width: 8),
                      TextButton.icon(
                        onPressed: () async {
                          final uri = Uri.parse('tel:${prof['phone']}');
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Қоңырау шалу мүмкін болмады'),
                              ),
                            );
                          }
                        },
                        icon: Icon(Icons.phone, color: Colors.deepPurple),
                        label: Text(
                          'Жазылу',
                          style: TextStyle(color: Colors.deepPurple,fontSize: 12),
                        ),
                      ),
                      const SizedBox(width: 8),
                      TextButton.icon(
                        onPressed: () {
                          _showQuestionDialog(context, prof['name'] ?? '');
                        },
                        icon: Icon(
                          Icons.message_outlined,
                          color: Colors.deepPurple,
                        ),
                        label: Text(
                          'Сұрақ қою',
                          style: TextStyle(color: Colors.deepPurple,fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showQuestionDialog(BuildContext context, String name) {
    final TextEditingController _controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Сұрақ қою'),
          content: TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: 'Сұрағыңызды жазыңыз...',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          actions: [
            TextButton(
              child: Text('Жіберу'),
              onPressed: () {
                String question = _controller.text.trim();
                if (question.isNotEmpty) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Сұрағыңыз жіберілді!')),
                  );
                  // Серверге жіберу логикасы осында қосылады
                }
              },
            ),
            TextButton(
              child: Text('Болдырмау'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        );
      },
    );
  }
}
