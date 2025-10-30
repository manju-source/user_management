import 'package:hive/hive.dart';

class HiveService {
  final Box userBox = Hive.box('userBox');

  void saveUser(String email, String role) {
    userBox.put('email', email);
    userBox.put('role', role);
  }

  Map<String, dynamic> getUser() {
    return {
      'email': userBox.get('email'),
      'role': userBox.get('role'),
    };
  }

  void clear() => userBox.clear();
}
