import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  
  static Future<void> saveUserSession(Map<String, dynamic> user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("id", user["id"].toString());
    await prefs.setString("name", user["name"]);
    await prefs.setString("email", user["email"]);
    await prefs.setString("role", user["role"]);
    if (user.containsKey("token")) {
      await prefs.setString("token", user["token"]);
    }
  }

  
  static Future<Map<String, dynamic>?> getUserSession() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey("id")) return null;

    return {
      "id": prefs.getString("id"),
      "name": prefs.getString("name"),
      "email": prefs.getString("email"),
      "role": prefs.getString("role"),
      "token": prefs.getString("token"),
    };
  }

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
