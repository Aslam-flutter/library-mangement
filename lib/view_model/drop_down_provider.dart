import 'package:flutter/material.dart';

class DropDownProvider extends ChangeNotifier {
  final List<String> categories = [
    'Fiction',
    'Non-fiction',
    'Mystery & Thriller',
    'Education',
    'Biography',
  ];
  String selectedCatergory = "Fiction";

  void selectCategory(String category) {
    selectedCatergory = category;
    notifyListeners();
  }
}
