import 'package:cloud_firestore/cloud_firestore.dart';

class FilterUserModel {
  final String? id;
  final String? libraryId;
  final String? name;
  final Timestamp? createdAt;
  final int? isActive;
  final String? email;

  FilterUserModel({
    this.id,
    this.libraryId,
    this.name,
    this.createdAt,
    this.isActive,
    this.email,
  });

  factory FilterUserModel.fromMap(Map<String, dynamic> json, String id) {
    return FilterUserModel(
      id: id,
      libraryId: json['libraryId'] ?? '',
      name: json['name'] ?? '',
      email: json['email'],
      isActive: json['isActive'],
      createdAt: json['createdAt'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'libraryId': libraryId,
      'name': name,
      'email': email,
      'isActive': isActive,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
    };
  }
}
