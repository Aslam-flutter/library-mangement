import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:library_management/core/const/colors.dart';
import 'package:library_management/core/const/widgets.dart';
import 'package:library_management/view_model/search_provider.dart';
import 'package:provider/provider.dart';

class UserDetails extends StatelessWidget {
  const UserDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final searchProvider = Provider.of<SearchProvider>(context);
    Future.microtask(() => searchProvider.getUsers());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: customText(text: 'Users', fs: 16, color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection("userDetails")
                .snapshots(),
            builder: (context, asyncSnapshot) {
              if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                Center(child: CircularProgressIndicator());
              }
              final userDetails = asyncSnapshot.data!.docs;
              if (userDetails.isEmpty) {
                Center(child: customText(text: "No user found"));
              }
              final length = userDetails.length;

              return Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          blurRadius: 1.5,
                          spreadRadius: 1.5,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.deepPurple.shade100,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.group,
                                color: Colors.deepPurple,
                                size: 28,
                              ),
                            ),
                            sh(10),
                            customText(
                              text: length.toString(),
                              fs: 24,
                              fw: FontWeight.bold,
                            ),
                            sh(6),
                            customText(
                              text: 'Total Users',
                              fs: 18,
                              color: Colors.black45,
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.green.shade100,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.person,
                                color: Colors.green,
                                size: 28,
                              ),
                            ),
                            sh(10),
                            customText(
                              text: length.toString(),
                              fs: 24,
                              fw: FontWeight.bold,
                            ),
                            sh(6),
                            customText(
                              text: 'Active Users',
                              fs: 18,
                              color: Colors.black45,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  sh(10),
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          blurRadius: 1.5,
                          spreadRadius: 1.5,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        TextField(
                          cursorColor: Colors.black54,
                          cursorHeight: 20,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            prefixIcon: Icon(
                              Icons.search,
                              color: Colors.black45,
                            ),
                            hint: customText(
                              text: 'Search users by name or Id...',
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
                          onChanged: (value) {
                            searchProvider.searchUsers(value);
                          },
                        ),
                        sh(10),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: searchProvider.filteredUsers.length,
                          itemBuilder: (context, index) {
                            final userName = userDetails[index]["name"];
                            final email = userDetails[index]["email"];
                            final id = userDetails[index]["libraryId"];
                            // final date = userDetails[index]["createdAt"];
                            final isActive = userDetails[index]["isActive"];
                            Timestamp timestamp =
                                userDetails[index]["createdAt"];
                            DateTime dateTime = timestamp.toDate();
                            String formattedDate = DateFormat(
                              "d MMM yyyy",
                            ).format(dateTime);
                            return Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.shade300,
                                        blurRadius: 1,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                  ),
                                  child: ListTile(
                                    leading: Container(
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.shade100,
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.person,
                                        color: Colors.orange,
                                      ),
                                    ),
                                    title: customText(
                                      text: userName,
                                      fs: 16,
                                      fw: FontWeight.bold,
                                    ),
                                    subtitle: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        customText(
                                          text: id,
                                          color: Colors.black45,
                                        ),
                                        customText(
                                          text: email,
                                          color: Colors.black45,
                                        ),
                                      ],
                                    ),
                                    trailing: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isActive == 1
                                                ? Colors.green.shade100
                                                : Colors.red.shade100,
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                          ),
                                          child: customText(
                                            text: isActive == 1
                                                ? 'Active'
                                                : 'Not active',
                                            color: isActive == 1
                                                ? Colors.green
                                                : Colors.red,
                                          ),
                                        ),
                                        customText(
                                          text: formattedDate,
                                          color: Colors.black45,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        onPressed: () {
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (context) => AddBookPage()),
          // );
        },
        child: Icon(Icons.add, color: Colors.white, size: 34),
      ),
    );
  }
}
