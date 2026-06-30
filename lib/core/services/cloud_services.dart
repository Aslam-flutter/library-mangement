import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:library_management/model/add_book_model.dart';
import 'package:library_management/model/add_details_model.dart';
import 'package:library_management/model/history_model.dart';
import 'package:library_management/model/issue_book_model.dart';

class CloudServices {
  Future<void> addUserDetails(AddDetailsModel model, String uid) async {
    try {
      await FirebaseFirestore.instance
          .collection('userDetails')
          .doc(uid)
          .set(model.toJson());
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> addAdminDetails(AddDetailsModel model, String uid) async {
    try {
      await FirebaseFirestore.instance
          .collection('adminDetails')
          .doc(uid)
          .set(model.toJson());
    } catch (e) {
      log(e.toString());
    }
  }

  // Future<void> addBookDetails(AddBookModel model) async {
  //   try {
  //     await FirebaseFirestore.instance.collection('books').add(model.toJson());
  //   } catch (e) {
  //     log(e.toString());
  //   }
  // }

  Future<void> issueBooks(IssueBookModel model, String id) async {
    try {
      await FirebaseFirestore.instance.collection('books').doc(id).update({
        "isIssue": model.isIssue,
        "issuedTo": model.issuedTo,
        "issueDate": model.issueDate,
        "dueDate": model.issueDate,
        "issuedToUid": model.issuedToUid,
      });
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> addBookDetails(AddBookModel model) async {
    final docRef = FirebaseFirestore.instance.collection('books').doc();

    model.bookId = docRef.id;

    await docRef.set(model.toJson());
  }

  Future<void> addBookHistory(
    HistoryModel model,
    String uid,
    String bookid,
  ) async {
    try {
      await FirebaseFirestore.instance
          .collection("userDetails")
          .doc(uid)
          .collection("history")
          .doc(bookid)
          .set(model.toJson());
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> updatBookHistory({String? uid, String? bookId}) async {
    try {
      await FirebaseFirestore.instance
          .collection("userDetails")
          .doc(uid)
          .collection("history")
          .doc(bookId)
          .update({"isReturned": 1, "dateReturned": Timestamp.now()});
    } catch (e) {
      log(e.toString());
    }
  }
}

//  await FirebaseFirestore.instance
//                       .collection("adminHomeDetails")
//                       .doc('hZI70BvejUk8sQlwbvrs')
//                       .update({"totalBooks": totalBooks});

// final doc = await FirebaseFirestore.instance
//                   .collection("books")
//                   .where('isIssued', isEqualTo: 1)
//                   .get();
//               String issuedBooks = doc.docs.length.toString();
//               await FirebaseFirestore.instance
//                   .collection("adminHomeDetails")
//                   .doc('hZI70BvejUk8sQlwbvrs')
//                   .update({"issuedBooks": issuedBooks});

Future<void> addBookHistory(
  HistoryModel model,
  String uid,
  String bookid,
) async {
  try {
    await FirebaseFirestore.instance
        .collection("userDetails")
        .doc(uid)
        .collection("history")
        .doc(bookid)
        .set(model.toJson());
  } catch (e) {
    log(e.toString());
  }
}
