class HistoryModel {
  String? bookName;
  String? bookAuthor;
  String? bookCategory;
  String? bookId;
  String? imageUrl;
  String? issuedOn;
  String? dueDate;
  int? isReturned;
  String? dateReturned;

  HistoryModel({
    this.bookName,
    this.bookAuthor,
    this.bookId,
    this.imageUrl,
    this.issuedOn,
    this.dueDate,
    this.isReturned,
    this.dateReturned,
    this.bookCategory,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      bookName: json['bookName'],
      bookAuthor: json['bookAuthor'],
      bookCategory: json['bookCategory'],
      bookId: json['bookId'],
      imageUrl: json['imageUrl'],
      issuedOn: json['issuedOn'],
      dueDate: json['dueDate'],
      isReturned: json['isReturned'],
      dateReturned: json["dateReturned"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bookName': bookName,
      'bookAuthor': bookAuthor,
      'bookId': bookId,
      'imageUrl': imageUrl,
      'issuedOn': issuedOn,
      'dueDate': dueDate,
      'isReturned': isReturned,
      'dateReturned': dateReturned,
      'bookCategory': bookCategory,
    };
  }
}
