import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:library_management/core/const/colors.dart';
import 'package:library_management/core/const/widgets.dart';
import 'package:library_management/view/auth/login_screen.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 365,
              child: Stack(
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: AppColors.primaryDark,
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.elliptical(300, 80),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 60,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(),
                            customText(
                              text: 'Profile',
                              fs: 16,
                              fw: FontWeight.bold,
                              color: Colors.white,
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.settings_outlined,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        sh(10),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          height: 250,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                spreadRadius: 1.5,
                                offset: Offset(1, 1),
                              ),
                            ],
                          ),
                          child: FutureBuilder(
                            future: FirebaseFirestore.instance
                                .collection("userDetails")
                                .doc(FirebaseAuth.instance.currentUser!.uid)
                                .get(),
                            builder: (context, asyncSnapshot) {
                              if (asyncSnapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return Center(
                                  child: CircularProgressIndicator(),
                                );
                              }

                              final user = asyncSnapshot.data!.data();
                              if (user == null) {
                                return Center(
                                  child: customText(text: 'No data'),
                                );
                              }
                              return Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  CircleAvatar(
                                    radius: 50,
                                    child: Icon(Icons.person, size: 60),
                                  ),
                                  // sh(4),
                                  customText(
                                    text: user["name"],
                                    fs: 20,
                                    fw: FontWeight.bold,
                                  ),
                                  // sh(2),
                                  customText(
                                    text: user["libraryId"],
                                    fs: 18,
                                    color: Colors.black54,
                                  ),
                                  // sh(2),
                                  customText(
                                    text: user["email"],
                                    fs: 18,
                                    color: Colors.black87,
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            sh(10),
            Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    spreadRadius: 1.5,
                    offset: Offset(1, 1),
                  ),
                ],
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.person_outline, color: Colors.black54),
                    title: customText(
                      text: 'Personal information',
                      color: Colors.black54,
                      fw: FontWeight.bold,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.black54,
                      size: 16,
                    ),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.book_online, color: Colors.black54),
                    title: customText(
                      text: 'My Issued Books',
                      color: Colors.black54,
                      fw: FontWeight.bold,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.black54,
                      size: 16,
                    ),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.history_rounded, color: Colors.black54),
                    title: customText(
                      text: 'Reading History',
                      color: Colors.black54,
                      fw: FontWeight.bold,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.black54,
                      size: 16,
                    ),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(
                      Icons.payment_outlined,
                      color: Colors.black54,
                    ),
                    title: customText(
                      text: 'Fines & Payments',
                      color: Colors.black54,
                      fw: FontWeight.bold,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.black54,
                      size: 16,
                    ),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.notifications, color: Colors.black54),
                    title: customText(
                      text: 'Notifications',
                      color: Colors.black54,
                      fw: FontWeight.bold,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.black54,
                      size: 16,
                    ),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.help_outline, color: Colors.black54),
                    title: customText(
                      text: 'Help & Support',
                      color: Colors.black54,
                      fw: FontWeight.bold,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.black54,
                      size: 16,
                    ),
                  ),
                  Divider(),
                  ListTile(
                    onTap: () async {
                      await FirebaseAuth.instance.signOut();
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                        (route) => false,
                      );
                    },
                    leading: Icon(Icons.logout_outlined, color: Colors.red),
                    title: customText(
                      text: 'Logout',
                      color: Colors.red,
                      fw: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
