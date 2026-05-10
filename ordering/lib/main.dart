import 'package:flutter/material.dart';
import 'package:ordering/Services/preferences.dart';
import 'package:ordering/Services/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Preferences().init();
  runApp(App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final Identities id = Identities();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
        animation: Listenable.merge([id]),
        builder: (context, child) {
          return MaterialApp(
            title: 'Ordering App',
            theme: ThemeData(
              primarySwatch: Colors.blue,
            ),
            home: id.Pages,
          );
    });
  }
}


