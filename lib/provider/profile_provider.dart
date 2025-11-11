import 'package:flutter/material.dart';

class ProfileProvider extends ChangeNotifier {
  String name = "Vinay Aanjna";
  String phone = "8871855460";
  String imageUrl = "https://i.pravatar.cc/150?img=5";

  void updateProfile(String newName, String newPhone) {
    name = newName;
    phone = newPhone;
    notifyListeners();
  }
}
