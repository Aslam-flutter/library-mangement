import 'package:flutter/material.dart';
import 'package:library_management/core/const/colors.dart';
import 'package:library_management/core/const/widgets.dart';
import 'package:library_management/view/screens/admin/add_book_page.dart';
import 'package:library_management/view/screens/admin/issue_book_page.dart';
import 'package:library_management/view/screens/user/home_screen(books).dart';
import 'package:library_management/view_model/drop_down_provider.dart';
import 'package:library_management/view_model/library_provider.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class BooksPage extends StatelessWidget {
  const BooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LibararyProvider>(context);
    final listProvider = Provider.of<DropDownProvider>(context);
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
        title: customText(text: 'Books', fs: 20, color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.filter_list, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              TextField(
                cursorColor: Colors.black54,
                cursorHeight: 20,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[200],
                  prefixIcon: Icon(Icons.search, color: Colors.black45),
                  hint: customText(
                    text: 'Search books by title or author...',
                    color: Colors.black45,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey[400]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey[400]!),
                  ),
                ),
              ),
              sh(16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    customContainer(
                      function: () {
                        provider.isContainerSelected = 0;
                        provider.selectContainer(0);
                      },
                      text: 'All',
                      textColor: provider.isContainerSelected == 0
                          ? Colors.white
                          : Colors.black54,
                      bgColor: provider.isContainerSelected == 0
                          ? AppColors.primaryDark
                          : Colors.blueGrey[100]!,
                    ),
                    customContainer(
                      function: () {
                        provider.isContainerSelected = 1;
                        provider.selectContainer(1);
                      },
                      text: listProvider.categories[0],
                      textColor: provider.isContainerSelected == 1
                          ? Colors.white
                          : Colors.black54,
                      bgColor: provider.isContainerSelected == 1
                          ? AppColors.primaryDark
                          : Colors.blueGrey[100]!,
                    ),
                    customContainer(
                      function: () {
                        provider.isContainerSelected = 2;
                        provider.selectContainer(2);
                      },
                      text: listProvider.categories[1],
                      textColor: provider.isContainerSelected == 2
                          ? Colors.white
                          : Colors.black54,
                      bgColor: provider.isContainerSelected == 2
                          ? AppColors.primaryDark
                          : Colors.blueGrey[100]!,
                    ),
                    customContainer(
                      function: () {
                        provider.isContainerSelected = 3;
                        provider.selectContainer(3);
                      },
                      text: listProvider.categories[2],
                      textColor: provider.isContainerSelected == 3
                          ? Colors.white
                          : Colors.black54,
                      bgColor: provider.isContainerSelected == 3
                          ? AppColors.primaryDark
                          : Colors.blueGrey[100]!,
                    ),
                    customContainer(
                      function: () {
                        provider.isContainerSelected = 4;
                        provider.selectContainer(4);
                      },
                      text: listProvider.categories[3],
                      textColor: provider.isContainerSelected == 4
                          ? Colors.white
                          : Colors.black54,
                      bgColor: provider.isContainerSelected == 4
                          ? AppColors.primaryDark
                          : Colors.blueGrey[100]!,
                    ),
                    customContainer(
                      function: () {
                        provider.isContainerSelected = 5;
                        provider.selectContainer(5);
                      },
                      text: listProvider.categories[4],
                      textColor: provider.isContainerSelected == 5
                          ? Colors.white
                          : Colors.black54,
                      bgColor: provider.isContainerSelected == 5
                          ? AppColors.primaryDark
                          : Colors.blueGrey[100]!,
                    ),
                  ],
                ),
              ),
              sh(16),
              StreamBuilder(
                stream: selectCategory(provider.isContainerSelected),
                initialData: DateTime.now(),

                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }

                  final booksDetails = asyncSnapshot.data!.docs;
                  if (booksDetails.isEmpty) {
                    return Center(
                      child: customText(text: 'No Book Details Here'),
                    );
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: booksDetails.length,
                    itemBuilder: (context, index) {
                      final bookName = booksDetails[index]["bookName"];
                      final bookAuthor = booksDetails[index]["bookAuthor"];
                      final bookCategory = booksDetails[index]["category"];
                      final imageUrl = booksDetails[index]["imageUrl"];
                      final bookId = booksDetails[index].id;
                      final isIssued = booksDetails[index]["isIssue"];
                      final issuedTo = booksDetails[index]["issuedTo"] ?? '';
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => IssueBookPage(
                                bookName: bookName,
                                bookAuthor: bookAuthor,
                                imageUrl: imageUrl,
                                category: bookCategory,
                                bookId: bookId,
                                isIssue: isIssued,
                                issuedTo: issuedTo,
                              ),
                            ),
                          );
                        },
                        child: Column(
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
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.network(
                                      imageUrl!,
                                      width: 60,
                                      height: 80,
                                      fit: BoxFit.cover,
                                      loadingBuilder:
                                          (context, child, progress) {
                                            if (progress == null) return child;

                                            return Shimmer.fromColors(
                                              baseColor: Colors.grey.shade300,
                                              highlightColor:
                                                  Colors.grey.shade100,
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
                                    //  imageUrl == null
                                    //     ? SizedBox(
                                    //         height: 22,
                                    //         width: 22,
                                    //         child: CircularProgressIndicator(
                                    //           color: AppColors.primaryDark,
                                    //         ),
                                    //       )
                                    //     // Shimmer.fromColors(
                                    //     //   baseColor: Colors.grey.shade300,
                                    //     //   highlightColor:
                                    //     //       Colors.grey.shade100,
                                    //     //   child: Container(
                                    //     //     width: 80,
                                    //     //     height: 60,
                                    //     //     color: Colors.white,
                                    //     //   ),
                                    //     // )
                                    //     : Image.network(
                                    //         imageUrl,
                                    //         errorBuilder: (_, __, ___) =>
                                    //             const Icon(Icons.broken_image),
                                    //         // 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-amFYW744uTxTMtxLLwzsLw0lKWy1m7hfXjHS30sghg&s=10',
                                    //         height: 80,
                                    //         width: 60,
                                    //       ),
                                  ),
                                  sw(10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      customText(
                                        text: bookName,
                                        fs: 18,
                                        fw: FontWeight.bold,
                                      ),
                                      sh(4),
                                      customText(
                                        text: bookAuthor,
                                        fs: 16,
                                        color: Colors.black45,
                                      ),
                                      sh(4),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isIssued == 0
                                              ? Colors.green.shade100
                                              : Colors.red.shade100,
                                          borderRadius: BorderRadius.circular(
                                            100,
                                          ),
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
                                ],
                              ),
                            ),
                            sh(12),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddBookPage()),
          );
        },
        child: Icon(Icons.add, color: Colors.white, size: 34),
      ),
    );
  }
}

InkWell customContainer({
  required String text,
  required Color textColor,
  required Color bgColor,
  required Function() function,
}) {
  return InkWell(
    onTap: function,
    child: Container(
      margin: EdgeInsets.only(right: 6),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(50),
      ),
      child: customText(text: text, fs: 16, color: textColor),
    ),
  );
}
