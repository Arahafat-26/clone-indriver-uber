import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage{
  Future<void> save<T> ({
    required String key,
    required Map<String, dynamic> value,
  }) async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode(value));
  }

  Future<T?> read<T>({
    required String key,
    required T Function(Map<String, dynamic> json) fromJson
  }) async{
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(key);

    if(data == null) return null;

    return fromJson(jsonDecode(data));
  }

  Future<void> remove(String key) async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }

  Future<void> clear(String key) async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}