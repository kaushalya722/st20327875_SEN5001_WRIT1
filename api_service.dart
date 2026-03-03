import 'dart:convert';
import "package:http/http.dart" as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';

class ApiService {
    static String get baseUrl {
    if (kIsWeb) {
      return "http://localhost/event_api"; 
    } else {
      return "http://10.0.2.2/event_api";  
    }
    }

  static Future<Map<String, dynamic>> login(
      String email,
      String password,
      ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }

  static Future<List<dynamic>> getEvents() async {
    final response = await http.get(
      Uri.parse("$baseUrl/events/get_events.php"),
    );

    return jsonDecode(response.body);
  }


  static Future<bool> register(String name, String email,
      String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/register.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "email": email,
        "password": password,
      }),
    );

    final data = jsonDecode(response.body);
    return data["success"] == true;
  }

  static Future<List<dynamic>> getevents() async {
    final response = await http.get(
      Uri.parse("$baseUrl/events/get_events.php"),
    );
    return jsonDecode(response.body);
  }

static Future<bool> addEvent(
  String title,
  String description,
  String event_date,
  String location,
  String time,
  String price,
  String image_url,
) async {
  try {
    final response = await http.post(
      Uri.parse("$baseUrl/events/add_event.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "title": title,
        "description": description,
        "event_date": event_date,
        "location": location,
        "time": time,
        "price": price,
        "image_url": image_url,
      }),
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    return jsonDecode(response.body)["success"] == true;

  } catch (e) {
    print("ERROR IS: $e");
    return false;
  }
}
  static Future<bool> updateEvent(Map event) async {
    final response = await http.post(
      Uri.parse("$baseUrl/events/update_event.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(event),
    );

    final data = jsonDecode(response.body);
    return data["success"] == true;
  }
  static Future<bool> updateprofile(Map user) async {
    final response = await http.post(
      Uri.parse("$baseUrl/events/update_user.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(user),
    );

    final data = jsonDecode(response.body);
    return data["success"] == true;
  }

  static Future<void> registerEvent(
      int eventId,
      String name,
      String email,
      ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/events/register_event.php"),
      body: {
        "event_id": eventId.toString(),
        "name": name,
        "email": email,
      },
    );

    print(response.body);
  }
  static Future<void> submitFeedback(
      int eventId,String username, String comment) async {
    await http.post(
      Uri.parse("$baseUrl/events/submit_feedback.php"),
      body: {
        "event_id": eventId.toString(),
        "username":username,
        "comment": comment,

      },
    );
  }
  static Future<List<dynamic>> getRegistrations() async {
    final response = await http.get(
      Uri.parse("$baseUrl/get_registrations.php"),
    );
    return jsonDecode(response.body);
  }

  static Future<List<dynamic>> getFeedbackList() async {
    final response = await http.get(
      Uri.parse("$baseUrl/get_feedback.php"),
    );
    return jsonDecode(response.body);
  }
 
static Future<void> saveUserSession(Map<String, dynamic> user) async { 
  final prefs = await SharedPreferences.getInstance(); 
  await prefs.setString("id", user["id"].toString()); 
  await prefs.setString("name", user["name"]); 
  await prefs.setString("email", user["email"]); 
  await prefs.setString("role", user["role"]); 
  await prefs.setString("token", user["token"]);

}

static Future<Map<String, dynamic>?> getUserSession() async { 
  final prefs = await SharedPreferences.getInstance(); 
  if (!prefs.containsKey("id")) return null; return { 
    "id": prefs.getString("id"), 
    "name": prefs.getString("name"), 
    "email": prefs.getString("email"), 
    "role": prefs.getString("role"), 
    "token": prefs.getString("token"), };
     }

static Future<void> clearSession() async { 
  final prefs = await SharedPreferences.getInstance(); await prefs.clear(); 
}
static Future<Map<String, dynamic>> updateUser(Map<String, dynamic> data) async { 
  final prefs = await SharedPreferences.getInstance(); 
  final token = prefs.getString("token"); 
  final response = await http.post( Uri.parse(
    "$baseUrl/get_user_profile.php"), 
    headers: { "Content-Type": "application/json", 
  "Authorization": "Bearer $token", 
  }, 
  body: jsonEncode(data), ); 
  return jsonDecode(response.body); 
  }

 static Future<bool> deleteEvent(int id) async {
  try {
    final response = await http.post(
      Uri.parse("$baseUrl/events/delete_event.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"id": id}),
    );
    print("Delete response: ${response.body}"); 
    final data = jsonDecode(response.body);
    return data["success"] == true;
  } catch (e) {
    print("Delete error: $e");
    return false;
  }
}


}

