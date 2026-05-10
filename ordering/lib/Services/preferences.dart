import 'package:shared_preferences/shared_preferences.dart';

class Preferences {
  static final Preferences _instance = Preferences._internal();
  SharedPreferences? _preferences;

  factory Preferences() => _instance;

  Preferences._internal();

  Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  String getMasterOrSlave() {
    return _preferences?.getString('masterOrSlave') ?? '';
  }

  void setMasterOrSlave(String value) {
    _preferences?.setString('masterOrSlave', value);
  }

  bool getDrinkView() {
    return _preferences?.getBool('drinkView') ?? false;
  }

  void setDrinkView(bool value) {
    _preferences?.setBool('drinkView', value);
  }

  bool getDouHuaView() {
    return _preferences?.getBool('douHuaView') ?? false;
  }

  void setDouHuaView(bool value) {
    _preferences?.setBool('douHuaView', value);
  }

  bool getVermicelliView() {
    return _preferences?.getBool('vermicelliView') ?? false;
  }

  void setVermicelliView(bool value) {
    _preferences?.setBool('vermicelliView', value);
  }

  bool getEggCakeView() {
    return _preferences?.getBool('eggCakeView') ?? false;
  }

  void setEggCakeView(bool value) {
    _preferences?.setBool('eggCakeView', value);
  }

  bool getScallionCakeView() {
    return _preferences?.getBool('scallionCakeView') ?? false;
  }

  void setScallionCakeView(bool value) {
    _preferences?.setBool('scallionCakeView', value);
  }

  List<String> getOrderNoWantToSee() {
    return _preferences?.getStringList('orderNoWantToSee') ?? [];
  }

  void setOrderNoWantToSee(List<String> value) {
    _preferences?.setStringList('orderNoWantToSee', value);
  }

  String getAuthId() {
    return _preferences?.getString('authId') ?? '';
  }

  void setAuthId(String value) {
    _preferences?.setString('authId', value);
  }
}