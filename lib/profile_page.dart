import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final String username = "Қолданушы";
  final String phoneNumber = "+7 777 123 45 67";
  bool _isDarkMode = true;
  String _language = "Қазақша";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.account_circle, color: Colors.deepPurple, size: 35),
            SizedBox(width: 10),
            Text(
              'Профиль',
              style: TextStyle(
                color: Colors.deepPurple,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage('assets/user_photo.png'),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        username,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      Text(
                        phoneNumber,
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.settings, color: Colors.deepPurple),
              title: Text('Настройки'),
            ),
            Divider(),

            ListTile(
              leading: Icon(Icons.brightness_6, color: Colors.deepPurple),
              title: Text('Режим'),
              subtitle: Text('Светлый / Тёмный'),
              trailing: Switch(
                value: _isDarkMode,
                onChanged: (value) {
                  setState(() {
                    _isDarkMode = value;
                  });
                },
              ),
            ),
            ListTile(
              leading: Icon(Icons.language, color: Colors.deepPurple),
              title: Text('Тіл'),
              subtitle: Text(_language),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  builder: (BuildContext context) {
                    return ListView(
                      children: [
                        ListTile(
                          title: Text("Қазақша"),
                          onTap: () {
                            setState(() {
                              _language = "Қазақша";
                            });
                            Navigator.pop(context);
                          },
                        ),
                        ListTile(
                          title: Text("Русский"),
                          onTap: () {
                            setState(() {
                              _language = "Русский";
                            });
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    );
                  },
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.notifications, color: Colors.deepPurple),
              title: Text('Уведомления'),
              subtitle: Text('Включить/выключить уведомления'),
              trailing: Switch(
                value: true, // Уведомления по умолчанию включены
                onChanged: (value) {
                  // Логика для включения/выключения уведомлений
                },
              ),
            ),
            ListTile(
              leading: Icon(Icons.lock, color: Colors.deepPurple),
              title: Text('Безопасность'),
              subtitle: Text('Настройки безопасности'),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Логика для перехода на настройки безопасности
              },
            ),
          ],
        ),
      ),
    );
  }
}
