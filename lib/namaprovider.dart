import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NameProvider extends ChangeNotifier {
  String _name = '';
  String get name => _name;

  static const String _nameKey = 'name_key';

  NameProvider() {
    _loadName();
  }

  void _loadName() async {
    final prefs = await SharedPreferences.getInstance();
    _name = prefs.getString(_nameKey) ?? '';
    notifyListeners();
  }

  void setName(String newName) async {
    _name = newName;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_nameKey, newName);
  }
}
