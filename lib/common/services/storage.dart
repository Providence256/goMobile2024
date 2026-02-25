import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  late final SharedPreferences _pref;

  Future<StorageService> init() async {
    _pref = await SharedPreferences.getInstance();

    return this;
  }

  Future<bool> setString(String key, String value) async {
    return await _pref.setString(key, value);
  }

  String getString(String key) {
    return _pref.getString(key) ?? '';
  }

  bool isLoggedIn() {
    return _pref.getString("REMEMBER_USER_DATA") != null ? true : false;
  }

  Future<bool> remove(String key) async {
    return _pref.remove(key);
  }
}
