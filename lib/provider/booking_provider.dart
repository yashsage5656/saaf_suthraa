import 'package:flutter/material.dart';

class BookingProvider extends ChangeNotifier {
  int quantity = 0;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String address = '';
  String description = '';

  void setQuantity(int value) {
    quantity = value;
    notifyListeners();
  }

  void setDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  void setTime(TimeOfDay time) {
    selectedTime = time;
    notifyListeners();
  }

  void setAddress(String value) {
    address = value;
    notifyListeners();
  }

  void setDescription(String value) {
    description = value;
    notifyListeners();
  }

  bool get isFormComplete =>
      quantity > 0 &&
          selectedDate != null &&
          selectedTime != null &&
          address.isNotEmpty;
}
