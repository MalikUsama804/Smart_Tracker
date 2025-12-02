import 'dart:io';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/activity.dart';
import '../services/api_service.dart';
import '../services/location_service.dart';
import '../services/image_service.dart';
import '../services/storage_service.dart';

class ActivityProvider with ChangeNotifier {
  final LocationService loc = LocationService();
  final ImageService img = ImageService();
  final ApiService api = ApiService();
  final StorageService storage = StorageService();

  List<Activity> activities = [];

  Future init() async {
    await storage.init();
    activities = storage.load();
    notifyListeners();
  }

  Future addActivity() async {
    final permission = await loc.requestPermission();
    if (!permission) return;

    final position = await loc.getLocation();
    final File? file = await img.capture();
    if (file == null) return;

    Activity a = Activity(
      id: const Uuid().v4(),
      latitude: position.latitude,
      longitude: position.longitude,
      imagePath: file.path,
      timestamp: DateTime.now(),
    );

    activities.insert(0, a);
    notifyListeners();

    await storage.save(a);
    await api.sendActivity(a);
  }

  Future fetchFromApi() async {
    final list = await api.getActivities();
    activities = list;
    notifyListeners();
  }

  Future deleteActivity(String id) async {
    await api.deleteActivity(id);
    activities.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}
