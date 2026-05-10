import 'package:flutter/material.dart';
import 'package:ordering/Pages/Master/complete_orders.dart';
import 'package:ordering/Pages/Master/orders.dart';
import 'package:ordering/Pages/Master/addOrders.dart';
import 'package:ordering/Pages/Master/Settings/settings.dart';

class masterPage extends StatefulWidget {
  final Function(String) onIdChanged;
  const masterPage({super.key,required this.onIdChanged});

  @override
  State<masterPage> createState() => _masterPageState();
}

class _masterPageState extends State<masterPage> {
  late int selectItem;
  late List<Widget> Pages;

  @override
  void initState() {
    super.initState();
    selectItem = 0;
    Pages =  [
      AddOrder(),
      Orders(),
      CompletedOrders(),
      Settings(onIdChanged: widget.onIdChanged,),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Pages[selectItem],
      bottomNavigationBar: BottomNavigationBar(
          items: BottomItems,
          selectedItemColor: Colors.blue,
          currentIndex: selectItem,
          unselectedItemColor: Colors.black,
          onTap: (int index) {
            setState(() {
              selectItem = index;
            });
          }
      ),
    );
  }

  List<BottomNavigationBarItem> BottomItems =  [
    const BottomNavigationBarItem(
      icon: Icon(Icons.library_add),
      label: '點餐',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.library_books),
      label: '未完成訂單',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.library_add_check),
      label: '已完成訂單',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.settings),
      label: '設定',
    ),
  ];
}