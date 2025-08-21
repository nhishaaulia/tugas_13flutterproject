import 'package:flutter/material.dart';
import 'package:tugas_13flutter/add/add.dart';
import 'package:tugas_13flutter/beranda%20list/beranda_list.dart';
import 'package:tugas_13flutter/mode%20review/review_page.dart';
import 'package:tugas_13flutter/statistik/stats_page.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  static const id = "/main";
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  static const List<Widget> _widgetOptions = <Widget>[
    Home1(),
    Tambah1(),
    Review1(),
    Statistic1(),
    // TentangAplikasi(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: _widgetOptions[_selectedIndex]),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFF7EB6),
        ),
      // endDrawer: Drawer(child: Column(children: [])),
      child: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
            // activeIcon: Icon(Icons.abc_outlined),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box), 
            label: 'Tambah'),
          BottomNavigationBarItem(
            icon: Icon(Icons.school), 
            label: 'Review'),
          BottomNavigationBarItem(
            icon: Icon(Icons.insights), 
            label: 'Statistik'),
        ],

        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFFFF7EB6),
        unselectedItemColor: Colors.black,
        onTap: (value) {
          // print(value);
          // print("Nilai SelecetedIndex Before : $_selectedIndex");

          // print("Nilai BotNav : $value");
          setState(() {
            _selectedIndex = value;
          });
          // print("Nilai SelecetedIndex After: $_selectedIndex");
        },
        // onTap: _onItemTapped,
      ),
      )
    );
  }
}