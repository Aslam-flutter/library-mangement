class IssueBookModel {
  int? isIssue;
  String? issuedTo;
  String? issueDate;
  String? dueDate;
  String? issuedToUid;
  String? bookId;

  IssueBookModel({
    this.isIssue,
    this.issuedTo,
    this.issueDate,
    this.dueDate,
    this.issuedToUid,
  });

  factory IssueBookModel.fromJson(Map<String, dynamic> json) {
    return IssueBookModel(
      isIssue: json['isIssued'],
      issuedTo: json['issuedTo'],
      issueDate: json['issueDate'],
      dueDate: json['dueDate'],
      issuedToUid: json["issuedToUid"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isIssue': isIssue,
      'issuedTo': issuedTo,
      'issueDate': issueDate,
      'dueDate': dueDate,
      'issueToUid': issuedToUid,
    };
  }

  IssueBookModel copyWith({
    int? isIssue,
    String? issuedTo,
    String? issueDate,
    String? dueDate,
    String? issuedToUid,
  }) {
    return IssueBookModel(
      isIssue: isIssue ?? this.isIssue,
      issuedTo: issuedTo ?? this.issuedTo,
      issueDate: issueDate ?? this.issueDate,
      dueDate: dueDate ?? this.dueDate,
      issuedToUid: issuedToUid ?? this.issuedToUid,
    );
  }
}
