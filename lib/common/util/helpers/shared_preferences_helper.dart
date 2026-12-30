import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  static SharedPreferences? sharedPreferences;

  static Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static T? getData<T>({required String key}) {
    if (T == String) return sharedPreferences?.getString(key) as T?;
    if (T == int) return sharedPreferences?.getInt(key) as T?;
    if (T == bool) return sharedPreferences?.getBool(key) as T?;
    if (T == double) return sharedPreferences?.getDouble(key) as T?;
    return null;
  }

  static T getDataWithDefault<T>({required String key, required T defaultValue}) {
    final value = getData<T>(key: key);
    return value ?? defaultValue;
  }

  static bool containsKey(String key) {
    return sharedPreferences?.containsKey(key) ?? false;
  }

  static Future<bool?> saveData({required String key, required dynamic value}) async {
    if (sharedPreferences == null) {
      if (kDebugMode) {
        print("SharedPreferences not initialized");
      }
      return null;
    }

    try {
      if (value is String) return await sharedPreferences!.setString(key, value);
      if (value is int) return await sharedPreferences!.setInt(key, value);
      if (value is bool) return await sharedPreferences!.setBool(key, value);
      if (value is double) return await sharedPreferences!.setDouble(key, value);
    } catch (e) {
      if (kDebugMode) {
        print("Failed to save data: $e");
      }
      return null;
    }
    return null;
  }

  static Future<bool?> removeData({required String key}) async {
    return await sharedPreferences?.remove(key);
  }

  static Future<void> clearData() async {
    await sharedPreferences?.clear();
  }
}
