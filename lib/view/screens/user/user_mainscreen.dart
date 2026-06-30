import 'package:flutter/material.dart';
import 'package:library_management/view/screens/user/home_screen(books).dart';
import 'package:library_management/view/screens/user/my_book_page.dart';
import 'package:library_management/view/screens/user/user_profile_page.dart';
import 'package:library_management/view_model/library_provider.dart';
import 'package:provider/provider.dart';

class UserMainscreen extends StatelessWidget {
  UserMainscreen({super.key});

  final List<Widget> pages = [
    UserHomePage(),
    MyBookPage(),
    UserProfilePage(),
    UserProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LibararyProvider>(context);
    return Scaffold(
      body: Center(child: pages[provider.selectedindex]),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: provider.selectedindex,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        onTap: (value) {
          provider.selectPage(value);
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_outlined),
            label: 'My Books',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
