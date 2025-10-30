import 'package:hive/hive.dart';
import '../models/user_model.dart';

class HiveService {
  static const String boxName = 'app_box';

  static Future<void> init() async {
    await Hive.openBox(boxName);
  }

  static Box _box() => Hive.box(boxName);

  static Future<void> saveUser(AppUser user) async {
    await _box().put('user', user.toJson());
  }

  static AppUser? getUser() {
    final data = _box().get('user');
    if (data == null) return null;
    return AppUser.fromJson(Map<String, dynamic>.from(data));
  }

  static Future<void> clear() async => await _box().clear();
}
