// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:library_management/model/user_model.dart';

// class LibararyProvider extends ChangeNotifier {
//   bool isLoading = false;
//   bool obscurePassword = true;
//   int isContainerSelected = 0;
//   String imageUrl = '';
//   String issueDate = DateFormat('dd MMM yyyy').format(DateTime.now());
//   String dueDate = DateFormat('dd MMM yyyy').format(DateTime.now());
//   int selectedindex = 0;
//   int isHistorySelected = 0;
//   String selectedUser = '';
//   List<UserModel> users = [];

//   void togglePassword() {
//     obscurePassword = !obscurePassword;
//     notifyListeners();
//   }

//   void setLoading(bool value) {
//     isLoading = value;
//     notifyListeners();
//   }

//   void selectContainer(int value) {
//     isContainerSelected = value;
//     notifyListeners();
//   }

//   Future<void> pickIssueDate(BuildContext context) async {
//     final pickerr = await showDatePicker(
//       context: context,
//       firstDate: DateTime(2026),
//       lastDate: DateTime(2100),
//       initialDate: DateTime.now(),
//     );
//     if (pickerr != null) {
//       issueDate = DateFormat('dd MMM yyyy').format(pickerr);
//       //  "${pickerr.day} ${pickerr.month} ${pickerr.year}";
//       notifyListeners();
//     }
//     notifyListeners();
//   }

//   Future<void> pickDueDate(BuildContext context) async {
//     final picker = await showDatePicker(
//       context: context,
//       firstDate: DateTime(2026),
//       lastDate: DateTime(2100),
//       initialDate: DateTime.now(),
//     );
//     if (picker != null) {
//       dueDate = DateFormat('dd MMM yyyy').format(picker);
//       notifyListeners();
//     }
//   }

//   void selectPage(int value) {
//     selectedindex = value;
//     notifyListeners();
//   }

//   void selectHistory(int value) {
//     isHistorySelected = value;
//     notifyListeners();
//   }

//   void selectUUUser(String value) {
//     selectedUser = value;
//     notifyListeners();
//   }

//   Future<void> fetchUsers() async {
//     final snapshot = await FirebaseFirestore.instance.collection('userDetails').get();

//     users = snapshot.docs
//         .map((doc) => UserModel.fromMap(doc.data(), doc.id))
//         .toList();

//     notifyListeners();
//   }
// }

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:library_management/model/user_model.dart';

class LibararyProvider extends ChangeNotifier {
  bool isLoading = false;

  bool obscurePassword = true;

  int isContainerSelected = 0;

  String imageUrl = '';

  String issueDate = DateFormat('dd MMM yyyy').format(DateTime.now());

  String dueDate = DateFormat('dd MMM yyyy').format(DateTime.now());

  int selectedindex = 0;

  int isHistorySelected = 0;

  String selecteddUser = '';

  String selecteddUserId = '';

  String selectedUserLibraryId = '';

  List<UserDetailsModel> users = [];

  void togglePassword() {
    obscurePassword = !obscurePassword;

    notifyListeners();
  }

  void setLoading(bool value) {
    isLoading = value;

    notifyListeners();
  }

  void selectContainer(int value) {
    isContainerSelected = value;

    notifyListeners();
  }

  Future<void> pickIssueDate(BuildContext context) async {
    final picker = await showDatePicker(
      context: context,

      firstDate: DateTime(2026),

      lastDate: DateTime(2100),

      initialDate: DateTime.now(),
    );

    if (picker != null) {
      issueDate = DateFormat('dd MMM yyyy').format(picker);

      notifyListeners();
    }
  }

  Future<void> pickDueDate(BuildContext context) async {
    final picker = await showDatePicker(
      context: context,

      firstDate: DateTime(2026),

      lastDate: DateTime(2100),

      initialDate: DateTime.now(),
    );

    if (picker != null) {
      dueDate = DateFormat('dd MMM yyyy').format(picker);

      notifyListeners();
    }
  }

  void selectPage(int value) {
    selectedindex = value;

    notifyListeners();
  }

  void selectHistory(int value) {
    isHistorySelected = value;

    notifyListeners();
  }

  void selectUUUser(String value, String id, String libraryId) {
    selecteddUser = value;
    selecteddUserId = id;
    selectedUserLibraryId = libraryId;

    notifyListeners();
  }

  Future<void> fetchUsers() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('userDetails')
        .get();

    users = snapshot.docs
        .map((doc) => UserDetailsModel.fromMap(doc.data(), doc.id))
        .toList();

    notifyListeners();
  }
}
