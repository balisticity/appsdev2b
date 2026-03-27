import 'package:flutter/material.dart';

void main() {
  runApp(const MobileApp());
}

class MobileApp extends StatelessWidget {
  const MobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple App',
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<String> _pageTitles = [
    "Home",
    "Profile",
    "Messages",
    "Settings",
  ];

  final List<IconData> _pageIcons = [
    Icons.home,
    Icons.person,
    Icons.message,
    Icons.settings,
  ];

  final List<String> _pageImageAssets = [
    'assets/images/home.png',
    'assets/images/profile.png',
    'assets/images/messages.png',
    'assets/images/settings.png',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }


  Widget _buildPage(int index) {
    return Container(
      key: ValueKey(index), 
      width: double.infinity,
      height: double.infinity,
      color: const Color(0xFFF2F2F2),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              elevation: 10,
              shadowColor: Colors.black26,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset(
                  _pageImageAssets[index],
                  width: 280,
                  height: 280,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              "${_pageTitles[index]} Page",
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F1F1F),
              ),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                "Welcome to the ${_pageTitles[index]} section!",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF555555),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      
      
      appBar: AppBar(
        title: const Text("GG App"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 44, 44, 46),
        foregroundColor: const Color.fromARGB(255, 255, 251, 251),

),


      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: const Text("Elon Musk"),
              accountEmail: const Text("elonmusk@mail.com"),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: AssetImage('assets/images/profile.png'),
              ),
              decoration: const BoxDecoration(
                color: Color(0xFF1A237E),
              ),
            ),
            ..._pageTitles.asMap().entries.map(
              (entry) {
                int idx = entry.key;
                return ListTile(
                  leading: Icon(_pageIcons[idx]),
                  title: Text(_pageTitles[idx]),
                  selected: _selectedIndex == idx,
                  selectedTileColor: const Color(0xFFE0E0E0),
                  onTap: () {
                    _onItemTapped(idx);
                    Navigator.pop(context);
                  },
                );
              },
            ).toList(),
          ],
        ),
      ),



      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (child, animation) {
          final slide = Tween<Offset>(
            begin: const Offset(0.2, 0),
            end: Offset.zero,
          ).animate(animation);

          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: slide,
              child: child,
            ),
          );
        },
        child: _buildPage(_selectedIndex),
      ),


      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF1A237E),
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        elevation: 10,
        items: _pageTitles.asMap().entries.map(
          (entry) {
            int idx = entry.key;
            return BottomNavigationBarItem(
              icon: Icon(_pageIcons[idx]),
              label: _pageTitles[idx],
            );
          },
        ).toList(),
      ),
    );
  }
}