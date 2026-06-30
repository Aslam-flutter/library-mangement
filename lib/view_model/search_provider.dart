import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:library_management/model/filter_user_model.dart';

class SearchProvider extends ChangeNotifier {
  List<FilterUserModel> allUsers = [];
  List<FilterUserModel> filteredUsers = [];

  Future<void> getUsers() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("userDetails")
        .get();

    allUsers = snapshot.docs
        .map((e) => FilterUserModel.fromMap(e.data(), e.id))
        .toList();

    filteredUsers = List.from(allUsers);

    notifyListeners();
  }

  void searchUsers(String value) {
    if (value.isEmpty) {
      filteredUsers = List.from(allUsers);
    } else {
      filteredUsers = allUsers.where((user) {
        return user.name!.toLowerCase().contains(value.toLowerCase()) ||
            user.libraryId!.toLowerCase().contains(value.toLowerCase());
      }).toList();
    }

    notifyListeners();
  }
}
