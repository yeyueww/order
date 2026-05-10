import 'package:flutter/material.dart';
import 'package:ordering/Pages/Slave/Settings/settings.dart';
import 'package:ordering/Pages/Slave/orders.dart';

class slavePage extends StatefulWidget {
  final Function(String) onIdChanged;
  const slavePage({super.key, required this.onIdChanged});

  @override
  State<slavePage> createState() => _slavePageState();
}

class _slavePageState extends State<slavePage> {
  late int selectItem;
  late List<Widget> Pages;

  @override
  void initState() {
    super.initState();
    selectItem = 0;
    Pages = [
      Orders(),
      Settings(onIdChanged: widget.onIdChanged,),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Pages[selectItem],
      bottomNavigationBar: BottomNavigationBar(
          items: BottomItems,
          currentIndex: selectItem,
          onTap: (int index) {
            setState(() {
              selectItem = index;
            });
          }
      ),
    );
  }

  List<BottomNavigationBarItem> BottomItems = [
    const BottomNavigationBarItem(
      icon: Icon(Icons.library_books),
      label: '訂單'
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.settings),
      label: '設定'
    ),
  ];
}