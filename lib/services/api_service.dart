import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/activity.dart';

class ApiService {
  final String baseUrl = "https://692f213791e00bafccd6af31.mockapi.io";


  Future<bool> sendActivity(Activity a) async {
    final res = await http.post(
      Uri.parse('$baseUrl/activities'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(a.toMap()),
    );
    return res.statusCode == 200 || res.statusCode == 201;
  }

  Future<List<Activity>> getActivities() async {
    final res = await http.get(Uri.parse('$baseUrl/activities'));
    List list = json.decode(res.body);
    return list.map((e) => Activity.fromMap(e)).toList();
  }

  Future<bool> deleteActivity(String id) async {
    final res = await http.delete(Uri.parse('$baseUrl/activities/$id'));
    return res.statusCode == 200;
  }
}
