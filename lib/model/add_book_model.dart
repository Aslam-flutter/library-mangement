class AddBookModel {
  String? bookId;
  String? bookName;
  String? bookAuthor;
  String? category;
  String? imageUrl;
  int? isIssued;
  String? issuedTo;
  String? issueDate;
  String? dueDate;

  AddBookModel({
    this.bookId,
    this.bookName,
    this.bookAuthor,
    this.category,
    this.imageUrl,
    this.dueDate,
    this.isIssued,
    this.issueDate,
    this.issuedTo,
  });

  factory AddBookModel.fromJson(Map<String, dynamic> json) {
    return AddBookModel(
      bookId: json["bookId"],
      bookName: json["bookName"],
      bookAuthor: json["bookAuthor"],
      category: json["category"],
      imageUrl: json["imageUrl"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "bookName": bookName,
      "bookAuthor": bookAuthor,
      "category": category,
      "imageUrl": imageUrl,
      "isIssue": 0,
      "issueDate": '',
      "issuedTo": '',
      "dueDate": '',
      "bookId": bookId,
    };
  }
}
