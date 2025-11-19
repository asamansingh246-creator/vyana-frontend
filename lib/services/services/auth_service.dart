import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user_model.dart';
import '../utils/app_constants.dart';

class AuthService {
  Future<bool> isLoggedIn() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(AppConstants.isLoggedInKey) ?? false;
  }

  Future<UserModel?> getCurrentUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString(AppConstants.userKey);
    if (userJson != null) {
      return UserModel.fromJson(json.decode(userJson));
    }
    return null;
  }

  Future<bool> login(String phoneOrId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Check if user exists (mock check)
    String? existingUser = prefs.getString('khabar_user_$phoneOrId');
    if (existingUser == null) {
      return false;
    }

    UserModel user = UserModel.fromJson(json.decode(existingUser));
    await prefs.setBool(AppConstants.isLoggedInKey, true);
    await prefs.setString(AppConstants.userKey, json.encode(user.toJson()));

    return true;
  }

  Future<bool> signup(String phone, String name, String email) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Check if user already exists
    String? existingUser = prefs.getString('khabar_user_$phone');
    if (existingUser != null) {
      return false;
    }

    // Generate Khabar ID
    String khabarId =
        'KH${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

    UserModel user = UserModel(
      phone: phone,
      name: name,
      email: email,
      khabarId: khabarId,
      createdAt: DateTime.now(),
    );

    // Save user data
    await prefs.setString('khabar_user_$phone', json.encode(user.toJson()));
    await prefs.setBool(AppConstants.isLoggedInKey, true);
    await prefs.setString(AppConstants.userKey, json.encode(user.toJson()));

    return true;
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.userKey);
    await prefs.setBool(AppConstants.isLoggedInKey, false);
  }

  Future<void> updateUser(UserModel user) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.userKey, json.encode(user.toJson()));
    await prefs.setString(
        'khabar_user_${user.phone}', json.encode(user.toJson()));
  }
}
