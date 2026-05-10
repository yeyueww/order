import 'package:flutter/material.dart';
import 'package:ordering/Services/preferences.dart';
import 'package:ordering/Pages/Slave/slave.dart';

class initPage extends StatefulWidget {
  final Function(String) onIdChanged;
  const initPage({super.key, required this.onIdChanged});

  @override
  State<initPage> createState() => _initPageState();
}

class _initPageState extends State<initPage> {
  int? _selectedOption;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('初始設定'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              "請選擇你的組別",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceOption(
                  title: "櫃台",
                  isSelected: _selectedOption == 2,
                  onTap: () {
                    setState(() {
                      _selectedOption = 2;
                    });
                  },
                ),
                const SizedBox(width: 20),
                // Slave 選項
                ChoiceOption(
                  title: "內場",
                  isSelected: _selectedOption == 1,
                  onTap: () {
                    setState(() {
                      _selectedOption = 1;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 50),

            ElevatedButton(
              onPressed: _selectedOption == null ? null : () {
                // 保存選擇
                if (_selectedOption == 2) {
                  widget.onIdChanged("master");
                } else {
                  widget.onIdChanged("slave");
                }
              },
              child: const Text('確認選擇'),
            ),
          ],
        ),
      ),
    );
  }
}

// 選項卡組件
class ChoiceOption extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const ChoiceOption({
    Key? key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.shade100 : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade400,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? Colors.blue.shade800 : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}