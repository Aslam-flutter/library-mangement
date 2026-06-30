// class UserrModel {
//   final String id;
//   final String libraryId;
//   final String name;

//   UserrModel({required this.id, required this.name, required this.libraryId});

//   factory UserrModel.fromMap(Map<String, dynamic> json, String id) {
//     return UserrModel(
//       id: id,
//       name: json['name'] ?? '',
//       libraryId: json["libraryId"] ?? '',
//     );
//   }
// }

class UserDetailsModel {
  final String id;
  final String libraryId;
  final String name;

  UserDetailsModel({
    required this.id,
    required this.name,
    required this.libraryId,
  });

  factory UserDetailsModel.fromMap(Map<String, dynamic> json, String id) {
    return UserDetailsModel(
      id: id,
      name: json['name'] ?? '',
      libraryId: json["libraryId"] ?? '',
    );
  }
}
