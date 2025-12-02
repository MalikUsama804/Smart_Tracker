import 'package:hive_flutter/hive_flutter.dart';
import '../models/activity.dart';

class StorageService {
  static const boxName = "recent_activities";

  Future init() async {
    await Hive.initFlutter();
    await Hive.openBox(boxName);
  }

  Future save(Activity a) async {
    final box = Hive.box(boxName);
    List stored = box.get('list', defaultValue: []);
    stored.insert(0, a.toMap());
    if (stored.length > 5) stored.removeLast();
    await box.put('list', stored);
  }

  List<Activity> load() {
    final box = Hive.box(boxName);
    final stored = box.get('list', defaultValue: []);
    return List<Activity>.from(
      stored.map((e) => Activity.fromMap(Map<String, dynamic>.from(e))),
    );
  }
}
