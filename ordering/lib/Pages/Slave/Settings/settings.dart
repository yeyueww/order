import 'package:flutter/material.dart';
import 'package:ordering/Pages/Slave/Settings/ItemsWantToSee.dart';
import 'package:ordering/Services/preferences.dart';

class Settings extends StatefulWidget {
  final Function(String) onIdChanged;
  const Settings({super.key, required this.onIdChanged});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("設定"),
      ),
      body: Center(
        child: Column(
          children: [
            ListTile(
                title: Text("職位"),
                subtitle: Text(Preferences().getMasterOrSlave() == "master" ? "櫃台" : "內場"),
                trailing: Icon(Icons.arrow_forward),
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text("選擇職位"),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                title: Text("櫃台"),
                                onTap: () {
                                  Navigator.of(context).pop();
                                  widget.onIdChanged("master");
                                },
                              ),
                              ListTile(
                                title: Text("內場"),
                                onTap: () {
                                  Navigator.of(context).pop();
                                  widget.onIdChanged("slave");
                                },
                              ),
                            ],
                          ),
                        );
                      }
                  );
                }
            ),
            ListTile(
                title: Text("想看見的項目"),
                trailing: Icon(Icons.arrow_forward),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ItemsWantToSee()));
                },
            )
          ],
        ),
      ),
    );
  }
}