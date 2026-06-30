import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:library_management/core/const/colors.dart';
import 'package:library_management/core/const/widgets.dart';
import 'package:library_management/view_model/library_provider.dart';
import 'package:provider/provider.dart';

class MyBookPage extends StatelessWidget {
  const MyBookPage({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LibararyProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        leading: null,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            customText(text: 'My Books', fs: 20, color: Colors.white),
            customText(
              text: 'Manage your issued books and history',
              fs: 10,
              color: Colors.grey.shade300,
            ),
          ],
        ),
        // actions: [
        //   IconButton(
        //     onPressed: () {},
        //     icon: Icon(Icons.filter_list, color: Colors.white),
        //   ),
        // ],
      ),
      body: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        provider.selectHistory(0);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: provider.isHistorySelected == 0
                              ? AppColors.primaryDark
                              : Colors.white,
                          border: Border(
                            left: BorderSide(color: Colors.black45),
                            bottom: BorderSide(color: Colors.black45),
                            top: BorderSide(color: Colors.black45),
                          ),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            bottomLeft: Radius.circular(10),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.menu_book,
                              color: provider.isHistorySelected == 0
                                  ? Colors.white
                                  : Colors.black87,
                            ),
                            sw(6),
                            customText(
                              text: 'Currently Issued',
                              color: provider.isHistorySelected == 0
                                  ? Colors.white
                                  : Colors.black87,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        provider.selectHistory(1);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: provider.isHistorySelected == 0
                              ? AppColors.background
                              : AppColors.primaryDark,
                          border: Border(
                            right: BorderSide(color: Colors.black45),
                            bottom: BorderSide(color: Colors.black45),
                            top: BorderSide(color: Colors.black45),
                          ),
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(10),
                            bottomRight: Radius.circular(10),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.history,
                              color: provider.isHistorySelected == 0
                                  ? Colors.black87
                                  : Colors.white,
                            ),
                            sw(6),
                            customText(
                              text: 'History',
                              color: provider.isHistorySelected == 0
                                  ? Colors.black
                                  : Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              sh(10),
              // customText(text: 'Currently Issued', fs: 16, fw: FontWeight.bold),
              //
              // sh(6),
              provider.isHistorySelected == 0
                  ? StreamBuilder(
                      stream: FirebaseFirestore.instance
                          .collection("userDetails")
                          .doc(FirebaseAuth.instance.currentUser!.uid)
                          .collection("history")
                          .where("isReturned", isEqualTo: 0)
                          .snapshots(),
                      builder: (context, asyncSnapshot) {
                        if (asyncSnapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        }
                        final history = asyncSnapshot.data!.docs;
                        if (history.isEmpty) {
                          return Center(
                            child: customText(
                              text: 'No book issued currently...',
                            ),
                          );
                        }
                        return ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: history.length,
                          itemBuilder: (context, index) {
                            final bookName = history[index]["bookName"];
                            final bookAuthor = history[index]["bookAuthor"];
                            final imageUrl = history[index]["imageUrl"];
                            final bookCategory = history[index]["bookCategory"];
                            // final isReturned = history[index]["isReturned"];
                            final issuedOn = history[index]["issuedOn"];
                            final dueDate = history[index]["dueDate"];
                            return Column(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.shade400,
                                        blurRadius: 1.5,
                                        spreadRadius: 1.5,
                                        offset: Offset(1.5, 1.5),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.network(
                                          imageUrl,
                                          // 'https://m.media-amazon.com/images/I/61De10B-ooL.AC_SX500.jpg',
                                          height: 180,
                                        ),
                                      ),
                                      sw(10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            customText(
                                              text: bookName,
                                              fs: 16,
                                              fw: FontWeight.bold,
                                            ),
                                            sh(6),
                                            customText(
                                              text: bookAuthor,
                                              fs: 14,
                                              fw: FontWeight.bold,
                                              color: Colors.black45,
                                            ),
                                            sh(6),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 2,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: Colors.blue.shade100,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          6,
                                                        ),
                                                  ),
                                                  child: customText(
                                                    text: bookCategory,
                                                    fs: 11,
                                                    fw: FontWeight.bold,
                                                    color: Colors.blue,
                                                  ),
                                                ),
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 2,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color:
                                                        Colors.green.shade100,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          6,
                                                        ),
                                                  ),
                                                  child: customText(
                                                    text:
                                                        // isReturned == 0
                                                        //     ?
                                                        'Issued',
                                                    // : 'Returned',
                                                    fs: 11,
                                                    fw: FontWeight.bold,
                                                    color: Colors.green,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            sh(14),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: Colors.black54,
                                                  size: 18,
                                                ),
                                                sw(6),
                                                customText(
                                                  text: 'Issued On',
                                                  fw: FontWeight.bold,
                                                  fs: 12,
                                                  color: Colors.black54,
                                                ),
                                                Spacer(),
                                                customText(
                                                  text: issuedOn,
                                                  color: Colors.black54,
                                                  fs: 12,
                                                  fw: FontWeight.bold,
                                                ),
                                              ],
                                            ),
                                            Divider(
                                              color: Colors.grey.shade300,
                                            ),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: Colors.black54,
                                                  size: 18,
                                                ),
                                                sw(6),
                                                customText(
                                                  text: 'Due Date',
                                                  fw: FontWeight.bold,
                                                  fs: 12,
                                                  color: Colors.black54,
                                                ),
                                                Spacer(),
                                                Column(
                                                  children: [
                                                    customText(
                                                      text: dueDate,
                                                      color: Colors.red,
                                                      fs: 12,
                                                      fw: FontWeight.bold,
                                                    ),
                                                    customText(
                                                      text:
                                                          '(${getDaysCount(issuedOn, dueDate)} days left)',
                                                      color: Colors.red,
                                                      fs: 12,
                                                      fw: FontWeight.bold,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                sh(10),
                              ],
                            );
                          },
                        );
                      },
                    )
                  : StreamBuilder(
                      stream: FirebaseFirestore.instance
                          .collection("userDetails")
                          .doc(FirebaseAuth.instance.currentUser!.uid)
                          .collection("history")
                          .orderBy("issuedOn")
                          .snapshots(),
                      builder: (context, asyncSnapshot) {
                        if (asyncSnapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        }
                        final history = asyncSnapshot.data!.docs;
                        if (history.isEmpty) {
                          return Center(
                            child: customText(text: 'No history...'),
                          );
                        }
                        return ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: history.length,
                          itemBuilder: (context, index) {
                            final bookName = history[index]["bookName"];
                            final bookAuthor = history[index]["bookAuthor"];
                            final imageUrl = history[index]["imageUrl"];
                            final bookCategory = history[index]["bookCategory"];
                            final isReturned = history[index]["isReturned"];
                            // final issuedOn = history[index]["issuedOn"];
                            // final dueDate = history[index]["dueDate"];
                            final dateReturned = history[index]["dateReturned"];
                            return Column(
                              children: [
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: history.length,
                                  itemBuilder: (context, index) {
                                    return Column(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(4),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey.shade300,
                                                blurRadius: 1.5,
                                                spreadRadius: 1.5,
                                                offset: Offset(1, 1),
                                              ),
                                            ],
                                          ),
                                          child: Row(
                                            children: [
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                child: Image.network(
                                                  imageUrl,
                                                  // 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQgV3A7_weIgTRxuaymhjcAXKTW8mml8NPXnA&s',
                                                  height: 100,
                                                ),
                                              ),
                                              sw(8),
                                              Expanded(
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        customText(
                                                          text: bookName,
                                                          fs: 16,
                                                          fw: FontWeight.bold,
                                                        ),
                                                        Container(
                                                          padding:
                                                              EdgeInsets.symmetric(
                                                                horizontal: 10,
                                                                vertical: 2,
                                                              ),
                                                          decoration: BoxDecoration(
                                                            color: Colors
                                                                .green
                                                                .shade100,
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  6,
                                                                ),
                                                          ),
                                                          child: customText(
                                                            text:
                                                                isReturned == 0
                                                                ? 'Reading'
                                                                : 'Returned',
                                                            fs: 12,
                                                            fw: FontWeight.bold,
                                                            color: Colors.green,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    sh(10),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        customText(
                                                          text: bookAuthor,
                                                          fs: 14,
                                                        ),
                                                        customText(
                                                          text: 'Returned On',
                                                          fs: 12,
                                                          fw: FontWeight.bold,
                                                          color: Colors.black54,
                                                        ),
                                                      ],
                                                    ),
                                                    sh(10),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Container(
                                                          padding:
                                                              EdgeInsets.symmetric(
                                                                horizontal: 10,
                                                                vertical: 2,
                                                              ),
                                                          decoration: BoxDecoration(
                                                            color: Colors
                                                                .blue
                                                                .shade100,
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  6,
                                                                ),
                                                          ),
                                                          child: customText(
                                                            text: bookCategory,
                                                            fs: 12,
                                                            fw: FontWeight.bold,
                                                            color: Colors.blue,
                                                          ),
                                                        ),
                                                        customText(
                                                          text: isReturned == 0
                                                              ? 'Not Returned yet'
                                                              : dateReturned,
                                                          fs: 12,
                                                          fw: FontWeight.bold,
                                                          color: Colors.black87,
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),

              //
              //
              //
              //
              //
            ],
          ),
        ),
      ),
    );
  }

  int getDaysCount(String issuedOn, String dueDate) {
    final format = DateFormat('dd MMM yyyy');

    DateTime issue = format.parse(issuedOn);
    DateTime due = format.parse(dueDate);

    return due.difference(issue).inDays;
  }
}
