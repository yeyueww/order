import 'package:flutter/material.dart';
import 'package:ordering/Services/preferences.dart';

class ItemsWantToSee extends StatefulWidget {
  const ItemsWantToSee({super.key});

  @override
  State<ItemsWantToSee> createState() => _ItemsWantToSeeState();
}

class _ItemsWantToSeeState extends State<ItemsWantToSee> {
  late bool DrinkView;
  late bool DouHuaView;
  late bool VermicelliView;
  late bool EggCakeView;
  late bool ScallionCakeView;

  @override
  void initState() {
    DrinkView = Preferences().getDrinkView();
    DouHuaView = Preferences().getDouHuaView();
    VermicelliView =Preferences().getVermicelliView();
    EggCakeView = Preferences().getEggCakeView();
    ScallionCakeView = Preferences().getScallionCakeView();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("想看的項目")
      ),
      body: Column(
        children: [
            ListTile(
              title: Text("飲料"),
              trailing: Switch(
                  value: DrinkView,
                  onChanged: (value) {
                    Preferences().setDrinkView(!DrinkView);
                    setState(() {
                      DrinkView = !DrinkView;
                    });
                  }
              ),
            ),
            ListTile(
                title: Text("豆花"),
                trailing: Switch(
                    value: DouHuaView,
                    onChanged: (value) {
                      Preferences().setDouHuaView(!DouHuaView);
                      setState(() {
                        DouHuaView = !DouHuaView;
                      });
                    }
                )
            ),
            ListTile(
                title: Text("炒米粉"),
                trailing: Switch(
                    value: VermicelliView,
                    onChanged: (value) {
                      Preferences().setVermicelliView(!VermicelliView);
                      setState(() {
                        VermicelliView = !VermicelliView;
                      });
                    }
                )
            ),
            ListTile(
                title: Text("蛋餅"),
                trailing: Switch(
                    value: EggCakeView,
                    onChanged: (value) {
                      Preferences().setEggCakeView(!EggCakeView);
                      setState(() {
                        EggCakeView = !EggCakeView;
                      });
                    }
                )
            ),
            ListTile(
                title: Text("聰油餅"),
                trailing: Switch(
                    value: ScallionCakeView,
                    onChanged: (value) {
                      Preferences().setScallionCakeView(!ScallionCakeView);
                      setState(() {
                        ScallionCakeView = !ScallionCakeView;
                      });
                    }
                )
            )
        ],
      ),
    );
  }
}
