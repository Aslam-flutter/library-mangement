import 'package:cloud_firestore/cloud_firestore.dart';

class AddDetailsModel {
  String? name;
  String? email;
  String? uid;
  String? libraryId;
  FieldValue? createdAt;
  int? isActive;

  AddDetailsModel({
    this.email,
    this.name,
    this.uid,
    this.libraryId,
    this.createdAt,
    this.isActive,
  });

  factory AddDetailsModel.fromJson(Map<String, dynamic> json) {
    return AddDetailsModel(
      email: json["email"],
      name: json["name"],
      uid: json["uid"],
      libraryId: json["libraryId"],
      createdAt: json["createdAt"],
      isActive: json["isActive"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "name": name,
      "uid": uid,
      "libraryId": libraryId,
      "createdAt": createdAt,
      "isActive": isActive,
    };
  }
}
