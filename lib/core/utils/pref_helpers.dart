import 'package:shared_preferences/shared_preferences.dart';

class PrefHelpers {
  static const String _tokenkey = "auth token";

  static Future<void> savetoken(String token) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString(_tokenkey, token);
  }

  static Future<String?> gettoken() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString(_tokenkey); 
  }

  static Future<void> cleartoken() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove(_tokenkey);
  }
}
