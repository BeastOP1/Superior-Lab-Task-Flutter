
import 'package:flutter/cupertino.dart';
import 'package:hassan_farooq_siddiqi/task13/models/user_model.dart';

class UserViewModel extends ChangeNotifier {
  final UserModel _user = UserModel();

  String get name => _user.name;
  String get email => _user.email;

  void updateUser(String name, String email) {
    _user.update(name, email);
    notifyListeners();
  }
}