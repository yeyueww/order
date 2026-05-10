import 'package:flutter/material.dart';
import 'package:ordering/Pages/firstStart.dart';
import 'package:ordering/Services/preferences.dart';
import 'package:ordering/Pages/Master/master.dart';
import 'package:ordering/Pages/Slave/slave.dart';
class Identities extends ChangeNotifier {
  late String MoS;
  late Widget Pages;

  Identities() {
    MoS = Preferences().getMasterOrSlave();
    Pages = getPage(MoS);
  }

  Widget getPage(String V){
    switch (V) {
      case 'master':
        return masterPage(onIdChanged: updateIdentities);
      case 'slave':
        return slavePage(onIdChanged: updateIdentities,);
      default:
        return initPage(onIdChanged: updateIdentities,);
    }
  }

  void updateIdentities(String V) {
    MoS = V;
    Preferences().setMasterOrSlave(V);
    Pages = getPage(MoS);
    notifyListeners();
  }
}