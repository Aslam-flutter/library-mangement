import 'package:flutter/material.dart';
import 'package:library_management/core/const/colors.dart';
import 'package:library_management/core/const/widgets.dart';
import 'package:library_management/core/services/cloud_services.dart';
import 'package:library_management/model/history_model.dart';
import 'package:library_management/model/issue_book_model.dart';
import 'package:library_management/model/user_model.dart';
import 'package:library_management/view_model/library_provider.dart';
import 'package:provider/provider.dart';

class IssueBookPage extends StatelessWidget {
  IssueBookPage({
    super.key,
    required this.bookName,
    required this.bookAuthor,
    required this.imageUrl,
    required this.category,
    required this.bookId,
    required this.isIssue,
    required this.issuedTo,
  });
  final String bookName;
  final String bookAuthor;
  final String imageUrl;
  final String category;
  final String bookId;
  final int isIssue;
  final String issuedTo;

  final noteCtr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LibararyProvider>(context);
    Future.microtask(() => provider.fetchUsers());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: customText(text: 'Issue Books', fs: 20, color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      imageUrl,
                      // 'https://m.media-amazon.com/images/I/81oTYifw1uL._AC_UF1000,1000_QL80_.jpg',
                      height: 200,
                      width: 140,
                      fit: BoxFit.cover,
                    ),
                  ),
                  sw(10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * .6,
                          child: customText(
                            text: bookName,
                            fs: 24,
                            fw: FontWeight.bold,
                          ),
                        ),
                        sh(20),
                        Row(
                          children: [
                            Icon(
                              Icons.person,
                              color: Colors.deepPurple.shade400,
                            ),
                            sw(4),

                            SizedBox(
                              width: MediaQuery.of(context).size.width * .45,
                              child: customText(text: bookAuthor, fs: 16),
                            ),
                          ],
                        ),
                        sh(20),
                        Row(
                          children: [
                            Icon(Icons.edit, color: Colors.deepPurple.shade400),
                            sw(4),
                            customText(text: category, fs: 16),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              sh(10),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  color:
                      //  Colors.green.shade100,
                      isIssue == 0
                      ? Colors.green.shade100
                      : Colors.red.shade100,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color:
                        // Colors.green.shade200,
                        isIssue == 0
                        ? Colors.green.shade200
                        : Colors.red.shade200,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      // Icons.check_circle,
                      isIssue == 0
                          ? Icons.check_circle
                          : Icons.library_add_check,
                      color:
                          //  Colors.green.shade800,
                          isIssue == 0
                          ? Colors.green.shade800
                          : Colors.red.shade800,
                    ),
                    sw(10),
                    customText(
                      text:
                          //  'Available',
                          isIssue == 0 ? 'Available' : 'Issued',
                      fs: 16,
                      fw: FontWeight.bold,
                      color:
                          // Colors.green.shade800,
                          isIssue == 0
                          ? Colors.green.shade800
                          : Colors.red.shade800,
                    ),
                  ],
                ),
              ),
              sh(10),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      spreadRadius: 1.5,
                      blurRadius: 1.5,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customText(
                      text: 'Issue This Book',
                      fs: 18,
                      fw: FontWeight.bold,
                      color: AppColors.primaryDark,
                    ),
                    sh(4),
                    customText(
                      text: 'Select a user to issue this book',
                      color: Colors.black45,
                    ),
                    sh(6),
                    /////////////////////////////////////////////////////////////////
                    ///////////////////////////////////////////////////////////////
                    ///////////////////////////////////////////////////////////////
                    ///////////////////////////////////////////////////////////
                    /////////////////////////////////////////////
                    ///                                 /////////////////////////////////////////////////
                    Autocomplete<UserDetailsModel>(
                      displayStringForOption: (user) => user.name,
                      optionsBuilder: (TextEditingValue value) {
                        if (value.text.isEmpty) {
                          return const Iterable<UserDetailsModel>.empty();
                        }

                        return provider.users.where((user) {
                          return user.name.toLowerCase().contains(
                            value.text.toLowerCase(),
                          );
                        });
                      },

                      onSelected: (UserDetailsModel user) {
                        provider.selectUUUser(
                          user.name,
                          user.id,
                          user.libraryId,
                        );
                      },

                      fieldViewBuilder:
                          (context, textCtr, focusNode, onSubmit) {
                            return TextField(
                              controller: textCtr,
                              readOnly: isIssue == 0 ? false : true,
                              focusNode: focusNode,

                              decoration: InputDecoration(
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: Colors.grey[400],
                                ),

                                hintText: isIssue == 0
                                    ? 'Search user by name'
                                    : issuedTo,

                                // : userName,''
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),

                                  borderSide: BorderSide(
                                    color: Color(0xFFBFB5DB),
                                  ),
                                ),

                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),

                                  borderSide: BorderSide(
                                    color: AppColors.primaryDark,
                                  ),
                                ),
                              ),
                            );
                          },

                      optionsViewBuilder: (context, onSelected, options) {
                        final users = options.toList().cast<UserDetailsModel>();

                        return Align(
                          alignment: Alignment.topLeft,

                          child: Material(
                            elevation: 6,

                            borderRadius: BorderRadius.circular(16),

                            child: Container(
                              width: MediaQuery.of(context).size.width * .7,

                              constraints: BoxConstraints(maxHeight: 150),

                              decoration: BoxDecoration(
                                color: Colors.white,

                                borderRadius: BorderRadius.circular(16),

                                border: Border.all(color: Color(0xFFE8EAF6)),
                              ),

                              child: ListView.builder(
                                itemCount: users.length,

                                itemBuilder: (context, index) {
                                  final user = users[index];

                                  return ListTile(
                                    onTap: () {
                                      onSelected(user);
                                    },

                                    leading: CircleAvatar(
                                      backgroundColor: Color(0xFFEEF2FF),
                                      child: Text(
                                        user.name.substring(0, 1).toUpperCase(),
                                      ),
                                    ),
                                    title: Text(user.name),
                                    subtitle: Text(user.libraryId),
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    ////////////////////////////////////////////////////////
                    ////////////////////////////////////////////////////
                    /////////////////////////////////////////////////////////////////////////////
                    ///////////////////////////////////////////////////////////////////
                    ///                     ////////////////////////////////////////////////

                    // TextField(
                    //   controller: userCtr,
                    //   decoration: InputDecoration(
                    //     prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                    //     hint: customText(
                    //       text: 'Search user by name or ID...',
                    //       color: Colors.black45,
                    //     ),
                    //     enabledBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(10),
                    //       borderSide: BorderSide(
                    //         color: const Color.fromARGB(255, 191, 181, 219),
                    //       ),
                    //     ),
                    //     focusedBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(10),
                    //       borderSide: BorderSide(
                    //         color: const Color.fromARGB(255, 191, 181, 219),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
              sh(10),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      spreadRadius: 1.5,
                      blurRadius: 1.5,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customText(
                      text: 'Issue Details',
                      fs: 18,
                      fw: FontWeight.bold,
                      color: AppColors.primaryDark,
                    ),
                    sh(4),
                    customText(
                      text: 'Set issue and due dates',
                      color: Colors.black45,
                    ),
                    sh(6),
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            customText(
                              text: 'Issue Date',
                              fs: 16,
                              fw: FontWeight.bold,
                            ),
                            sh(4),
                            InkWell(
                              onTap: () {
                                provider.pickIssueDate(context);
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width * .42,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.shade300,
                                      spreadRadius: 1.5,
                                      blurRadius: 1.5,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_month_outlined,
                                      color: Colors.black45,
                                    ),
                                    sw(6),
                                    customText(
                                      text: provider.issueDate,
                                      color: Colors.black45,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        sw(14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            customText(
                              text: 'Due Date',
                              fs: 16,
                              fw: FontWeight.bold,
                            ),
                            sh(4),
                            InkWell(
                              onTap: () {
                                provider.pickDueDate(context);
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width * .42,
                                //  176,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.shade300,
                                      spreadRadius: 1.5,
                                      blurRadius: 1.5,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_month_outlined,
                                      color: Colors.black45,
                                    ),
                                    sw(6),
                                    customText(
                                      text: provider.dueDate,
                                      color: Colors.black45,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    sh(10),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Notes',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: '(Optional)',
                            style: TextStyle(fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                    sh(6),
                    TextField(
                      controller: noteCtr,
                      maxLines: 2,
                      decoration: InputDecoration(
                        hint: customText(
                          text: 'Add any notes...',
                          color: Colors.black45,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: SizedBox(
          height: 54,
          width: double.infinity,
          child: FloatingActionButton(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: isIssue == 0
                ? AppColors.primaryDark
                : Colors.green,
            onPressed: () async {
              if (isIssue == 0) {
                if (provider.selecteddUser.trim().isNotEmpty) {
                  provider.setLoading(true);
                  IssueBookModel model = IssueBookModel(
                    isIssue: 1,
                    issuedTo: provider.selecteddUser.trim(),
                    issueDate: provider.issueDate.trim(),
                    dueDate: provider.dueDate.trim(),
                    issuedToUid: provider.selecteddUserId.trim(),
                  );
                  await CloudServices().issueBooks(model, bookId);
                  HistoryModel historyModel = HistoryModel(
                    bookName: bookName,
                    bookAuthor: bookAuthor,
                    bookId: bookId,
                    dateReturned: '',
                    bookCategory: category,
                    dueDate: provider.dueDate.trim(),
                    issuedOn: provider.issueDate.trim(),
                    imageUrl: imageUrl,
                    isReturned: 0,
                  );
                  // await CloudServices().addBookHistory(
                  //   historyModel,
                  //   provider.selecteddUserId,
                  //   bookId,
                  // );
                  await addBookHistory(
                    historyModel,
                    provider.selecteddUserId,
                    bookId,
                  );
                  Navigator.pop(context);
                  provider.setLoading(false);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.red,
                      content: Text('Please select a user'),
                    ),
                  );
                  return;
                }
              } else {
                provider.setLoading(true);
                await CloudServices().issueBooks(
                  IssueBookModel(
                    isIssue: 0,
                    dueDate: '',
                    issueDate: '',
                    issuedTo: '',
                    issuedToUid: '',
                  ),
                  bookId,
                );
                await CloudServices().updatBookHistory(
                  uid: provider.selecteddUserId,
                  bookId: bookId,
                );

                Navigator.pop(context);
                provider.setLoading(false);
                // ScaffoldMessenger.of(context).showSnackBar(
                //   SnackBar(
                //     backgroundColor: const Color.fromARGB(255, 255, 17, 0),
                //     content: customText(
                //       text: "This book is already issued!",
                //       color: Colors.white,
                //     ),
                //   ),
                // );
              }
            },
            child: provider.isLoading == true
                ? SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(color: Colors.white),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.article_outlined, color: Colors.white),
                      sw(6),
                      customText(
                        text: isIssue == 0 ? 'Issue Book' : 'Return Book',
                        color: Colors.white,
                        fs: 16,
                        fw: FontWeight.bold,
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
