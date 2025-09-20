import 'dart:async';
import 'package:flutter/material.dart';
import 'chat_screen.dart';
import 'job_list_page.dart';
import 'profile_page.dart';
import 'tests_page.dart';
import 'university_list_page.dart';
import 'college_list_page.dart';
import 'search_page.dart';
import 'proforientators_page.dart';
import 'career_resources_page.dart';
import 'project_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final String username = "Қолданушы";

  final PageController _pageController = PageController();
  int _currentBannerPage = 0;
  Timer? _timer;

  final List<String> _bannerImages = [
    'assets/banner1.png',
    'assets/banner2.png',
    'assets/banner3.png',
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 3), (Timer timer) {
      if (_currentBannerPage < _bannerImages.length - 1) {
        _currentBannerPage++;
      } else {
        _currentBannerPage = 0;
      }
      _pageController.animateToPage(
        _currentBannerPage,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100.0),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.white,
                      backgroundImage: AssetImage('assets/user_photo.png'),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Сәлем, $username!',
                      style: TextStyle(
                        color: Colors.deepPurple,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: Icon(
                    Icons.notifications,
                    color: Colors.deepPurple,
                    size: 27,
                  ),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Іздеу жолы
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[200],
                  hintText: 'Іздеу тесттер, ЖОО, мамандықтар т.б',
                  prefixIcon: Icon(Icons.search, color: Colors.deepPurple),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SearchPage()),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            // Баннер
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                height: 280,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.0),
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _bannerImages.length,
                    itemBuilder: (context, index) {
                      return Image.asset(
                        _bannerImages[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Тор карточкалар
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                childAspectRatio: 1.0,
                children: [
                  _buildCategoryCard('assets/job_image.png', 'Мамандықтар', context),
                  _buildCategoryCard('assets/test_image.png', 'Тесттер', context),
                  _buildCategoryCard('assets/university_image.png', 'ЖОО', context),
                  _buildCategoryCard('assets/college_image.png', 'Колледж', context),
                  _buildCategoryCard('assets/project_image.png', 'Проект жайлы', context),
                  _buildCategoryCard('assets/chat_image.png', 'Чат-Бот', context),
                  _buildCategoryCard('assets/proforientator_image.png', 'Кәсіби бағыт беру', context),
                  _buildCategoryCard('assets/makala.png', 'Мақалалар', context),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Басты бет'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Іздеу'),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: 'Профиль'),
        ],
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => SearchPage()));
          } else if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => ProfilePage()));
          }
        },
      ),
    );
  }

  Widget _buildCategoryCard(String imagePath, String title, BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 5.0,
      color: Colors.white,
      shadowColor: Colors.black.withOpacity(0.1),
      child: InkWell(
        onTap: () {
          if (title == 'Мамандықтар') {
            Navigator.push(context, MaterialPageRoute(builder: (context) => JobListPage()));
          } else if (title == 'Чат-Бот') {
            Navigator.push(context, MaterialPageRoute(builder: (context) => ChatScreen()));
          } else if (title == 'Тесттер') {
            Navigator.push(context, MaterialPageRoute(builder: (context) => TestsPage()));
          } else if (title == 'ЖОО') {
            Navigator.push(context, MaterialPageRoute(builder: (context) => UniversityListPage()));
          } else if (title == 'Колледж') {
            Navigator.push(context, MaterialPageRoute(builder: (context) => CollegeListPage()));
          } else if (title == 'Кәсіби бағыт беру') {
            Navigator.push(context, MaterialPageRoute(builder: (context) => ProforientatorsPage()));
          } else if (title == 'Проект жайлы') {
            Navigator.push(context, MaterialPageRoute(builder: (context) => ProjectPage()));
          } else if (title == 'Мақалалар') {
            Navigator.push(context, MaterialPageRoute(builder: (context) => CareerResourcesPage()));
          }
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Image.asset(
                imagePath,
                height: 80,
                width: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
