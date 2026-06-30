import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:library_management/core/const/colors.dart';
import 'package:library_management/core/const/widgets.dart';
import 'package:library_management/view/auth/login_screen.dart';
import 'package:library_management/view/screens/admin/add_book_page.dart';
import 'package:library_management/view/screens/admin/available_book_details.dart';
import 'package:library_management/view/screens/admin/books_page.dart';
import 'package:library_management/view/screens/admin/issued_book_details.dart';
import 'package:library_management/view/screens/admin/user_details.dart';
import 'package:shimmer/shimmer.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: customText(text: 'Dashboard', fs: 16, color: Colors.white),
        actions: [
          IconButton(
            onPressed: () async {
              showCupertinoDialog(
                context: context,
                builder: (context) {
                  return CupertinoAlertDialog(
                    title: customText(
                      text: 'Are you sure you want to log out?',
                    ),
                    actions: [
                      MaterialButton(
                        onPressed: () async {
                          Navigator.pop(context);
                        },
                        child: customText(text: 'Cancel'),
                      ),
                      MaterialButton(
                        onPressed: () async {
                          await FirebaseAuth.instance.signOut();
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                            (route) => false,
                          );
                        },
                        child: customText(text: 'Log out', color: Colors.red),
                      ),
                    ],
                  );
                },
              );
            },
            icon: Icon(Icons.logout_outlined, color: Colors.white),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customText(text: 'Hello, Admin', fs: 24, fw: FontWeight.bold),
                sh(4),
                customText(
                  text: 'Here\'s what\'s happening today.',
                  fs: 16,
                  color: Colors.black45,
                ),
                sh(16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Center(
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BooksPage(),
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey[200]!,
                                  spreadRadius: 1.5,
                                  blurRadius: 1.5,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.book,
                                  size: 60,
                                  color: AppColors.primary,
                                ),
                                sw(4),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    StreamBuilder(
                                      // initialData: DateTime.now(),
                                      stream: FirebaseFirestore.instance
                                          .collection("books")
                                          .snapshots(),
                                      builder: (context, asyncSnapshot) {
                                        if (asyncSnapshot.connectionState ==
                                            ConnectionState.waiting) {
                                          return Center(
                                            child: SizedBox(
                                              height: 18,
                                              width: 18,
                                              child: CircularProgressIndicator(
                                                color: Colors.black,
                                              ),
                                            ),
                                          );
                                        }
                                        final bookDoc =
                                            asyncSnapshot.data!.docs;
                                        int totalBooks = 0;
                                        totalBooks = bookDoc.length;
                                        return customText(
                                          text: totalBooks.toString(),
                                          fs: 24,
                                          fw: FontWeight.bold,
                                        );
                                      },
                                    ),
                                    sh(6),
                                    SizedBox(
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.25,
                                      child: customText(
                                        text: 'Total Books',
                                        fs: 16,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    sw(14),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => UserDetails(),
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey[200]!,
                                spreadRadius: 1.5,
                                blurRadius: 1.5,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.group, size: 60, color: Colors.green),
                              sw(6),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  customText(
                                    text: '0',
                                    fs: 24,
                                    fw: FontWeight.bold,
                                  ),
                                  sh(4),
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width *
                                        0.25,
                                    child: customText(
                                      text: 'Total Users',
                                      fs: 16,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                sh(16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => IssuedBookDetails(),
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey[200]!,
                                spreadRadius: 1.5,
                                blurRadius: 1.5,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.folder,
                                size: 60,
                                color: Colors.deepOrangeAccent,
                              ),
                              sw(6),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  StreamBuilder(
                                    stream: FirebaseFirestore.instance
                                        .collection("books")
                                        .where("isIssue", isEqualTo: 1)
                                        .snapshots(),
                                    builder: (context, asyncSnapshot) {
                                      if (asyncSnapshot.connectionState ==
                                          ConnectionState.waiting) {
                                        return Center(
                                          child: SizedBox(
                                            height: 18,
                                            width: 18,
                                            child: CircularProgressIndicator(
                                              color: Colors.black,
                                            ),
                                          ),
                                        );
                                      }
                                      final bookDoc = asyncSnapshot.data!.docs;
                                      int totalBooks = 0;
                                      totalBooks = bookDoc.length;
                                      return customText(
                                        text: totalBooks.toString(),
                                        fs: 24,
                                        fw: FontWeight.bold,
                                      );
                                    },
                                  ),
                                  sh(4),
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width *
                                        0.25,
                                    child: customText(
                                      text: 'Issued Books',
                                      fs: 16,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    sw(14),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AvailableBooksDetails(),
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey[200]!,
                                spreadRadius: 1.5,
                                blurRadius: 1.5,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.bookmark,
                                size: 60,
                                color: Colors.purpleAccent,
                              ),
                              sw(4),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  StreamBuilder(
                                    stream: FirebaseFirestore.instance
                                        .collection("books")
                                        .where("isIssue", isEqualTo: 0)
                                        .snapshots(),
                                    builder: (context, asyncSnapshot) {
                                      if (asyncSnapshot.connectionState ==
                                          ConnectionState.waiting) {
                                        return Center(
                                          child: SizedBox(
                                            height: 18,
                                            width: 18,
                                            child: CircularProgressIndicator(
                                              color: Colors.black,
                                            ),
                                          ),
                                        );
                                      }
                                      final bookDoc = asyncSnapshot.data!.docs;
                                      int totalBooks = 0;
                                      totalBooks = bookDoc.length;
                                      return customText(
                                        text: totalBooks.toString(),
                                        fs: 24,
                                        fw: FontWeight.bold,
                                      );
                                    },
                                  ),
                                  sh(4),
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width *
                                        0.25,
                                    child: customText(
                                      text: 'Available Books',
                                      fs: 16,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                sh(14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    customText(
                      text: 'Recent Books',
                      fs: 20,
                      fw: FontWeight.bold,
                    ),
                    TextButton(
                      onPressed: () {},
                      child: customText(
                        text: 'View All',
                        fs: 16,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ],
                ),
                sh(10),
                StreamBuilder(
                  stream: FirebaseFirestore.instance
                      .collection("books")
                      .snapshots(),
                  builder: (context, asyncSnapshot) {
                    if (asyncSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }

                    final booksDetails = asyncSnapshot.data!.docs;
                    if (booksDetails.isEmpty) {
                      return ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: MediaQuery.of(context).size.height * 0.50,
                        ),
                        child: Center(
                          child: customText(text: 'No Book Details Here'),
                        ),
                      );
                    }
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: booksDetails.length >= 5
                          ? 5
                          : booksDetails.length,
                      itemBuilder: (context, index) {
                        final bookName = booksDetails[index]["bookName"];
                        final bookAuthor = booksDetails[index]["bookAuthor"];
                        // final bookCategory = booksDetails[index]["category"];
                        final imageUrl = booksDetails[index]["imageUrl"];
                        final isIssued = booksDetails[index]["isIssue"];
                        return Column(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey[300]!,
                                    blurRadius: 1.5,
                                    spreadRadius: 1.5,
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Image.network(
                                    imageUrl!,
                                    width: 60,
                                    height: 80,
                                    fit: BoxFit.cover,
                                    loadingBuilder: (context, child, progress) {
                                      if (progress == null) return child;

                                      return Shimmer.fromColors(
                                        baseColor: Colors.grey.shade300,
                                        highlightColor: Colors.grey.shade100,
                                        child: Container(
                                          width: 60,
                                          height: 80,
                                          color: Colors.white,
                                        ),
                                      );
                                    },
                                    errorBuilder: (_, __, ___) =>
                                        const Icon(Icons.broken_image),
                                  ),
                                  sw(10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                            .5,
                                        child: customText(
                                          text: bookName,
                                          fs: 18,
                                          fw: FontWeight.bold,
                                        ),
                                      ),
                                      sh(4),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                            .5,
                                        child: customText(
                                          text: bookAuthor,
                                          fs: 16,
                                          color: Colors.black45,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isIssued == 0
                                          ? Colors.green.shade100
                                          : Colors.red.shade100,
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                    child: customText(
                                      text: isIssued == 0
                                          ? 'Available'
                                          : 'Issued',
                                      fs: 14,
                                      fw: FontWeight.bold,
                                      color: isIssued == 0
                                          ? Colors.green
                                          : Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            sh(12),
                          ],
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddBookPage()),
          );
        },
        // child: Icon(Icons.add, color: Colors.white, size: 34),
        label: customText(
          text: 'Add books',
          fs: 16,
          fw: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
