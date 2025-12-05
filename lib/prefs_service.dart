import 'package:shared_preferences/shared_preferences.dart';

class PrefsService {
  Future <void> saveName(String name) async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", name);
  }

  Future<String?> getName () async{
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("username");
  }

  Future<void> clearName() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("username");
  }
}