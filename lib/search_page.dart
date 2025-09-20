import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  final String category;
  SearchPage({this.category = ''});

  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  TextEditingController _searchController = TextEditingController();
  List<String> _allItems = [
    'Мамандықтар',
    'ЖОО',
    'Колледждер',
    'Тесттер',
    'Проекттер',
    'Чат-Бот',
    'Интернет маркетинг',
    'Бағдарламалау',
  ];
  List<String> _filteredItems = [];

  @override
  void initState() {
    super.initState();
    // Әдепкі нәтижелер
    _filteredItems = _allItems;
  }

  void _filterSearchResults(String query) {
    List<String> dummySearchList = [];
    dummySearchList.addAll(_allItems);
    if (query.isNotEmpty) {
      List<String> dummyListData = [];
      dummySearchList.forEach((item) {
        if (item.toLowerCase().contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        _filteredItems.clear();
        _filteredItems.addAll(dummyListData);
      });
    } else {
      setState(() {
        _filteredItems.clear();
        _filteredItems.addAll(_allItems);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: TextField(
            controller: _searchController,
            onChanged: _filterSearchResults,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: 'Іздеу...',
              prefixIcon: Icon(Icons.search, color: Colors.deepPurple),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30.0),
                borderSide: BorderSide.none,
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 10.0),
            ),
          ),
        ),
      ),
      body:
      _filteredItems.isNotEmpty
          ? ListView.builder(
        itemCount: _filteredItems.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
            child: ListTile(
              title: Text(
                _filteredItems[index],
                style: TextStyle(fontSize: 18),
              ),
              onTap: () {
                // Әрбір элементті басқанда не болатынын орнату
                print('${_filteredItems[index]} таңдалды');
              },
            ),
          );
        },
      )
          : Center(
        child: Text(
          'Нәтижелер табылмады',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      ),
    );
  }
}
