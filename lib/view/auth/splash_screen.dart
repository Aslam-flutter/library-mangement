import 'dart:async';
import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:library_management/view/auth/login_screen.dart';
import 'package:library_management/view/screens/admin/admin_home_screen.dart';
import 'package:library_management/view/screens/user/user_mainscreen.dart';
import 'package:library_management/view_model/notification_provider.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Reads provider instance cleanly without triggering redundant widget rebuilds
      Provider.of<NotificationProvider>(
        context,
        listen: false,
      ).initNotificationSetup();
    });
    Timer(Duration(milliseconds: 2000), () {
      Navigator.pushAndRemoveUntil(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) {
            return AuthGate();
          },
        ),
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo_image.jpg', width: 160),
            SizedBox(height: 10),
            Text(
              'Library',
              style: TextStyle(
                fontSize: 28,
                color: Colors.deepPurpleAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Management System',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late Future<Widget> _roleFuture;

  @override
  void initState() {
    super.initState();
    _roleFuture = roleBasedLogin();
  }

  Future<Widget> roleBasedLogin() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return LoginScreen();
    }

    final userDoc = await FirebaseFirestore.instance
        .collection("userDetails")
        .doc(user.uid)
        .get();

    if (userDoc.exists) {
      return UserMainscreen();
    }

    final adminDoc = await FirebaseFirestore.instance
        .collection("adminDetails")
        .doc(user.uid)
        .get();
    log(user.uid);

    if (adminDoc.exists) {
      return AdminHomeScreen();
    }

    return LoginScreen();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _roleFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          return snapshot.data!;
        }

        return LoginScreen();
      },
    );
  }
}

// class AuthGate extends StatefulWidget {
//   const AuthGate({super.key});

//   @override
//   State<AuthGate> createState() => _AuthGateState();
// }

// class _AuthGateState extends State<AuthGate> {
//   Future<Widget> roleBasedLogin() async {
//     final user = FirebaseAuth.instance.currentUser;

//     if (user == null) {
//       return LoginScreen();
//     }

//     final userDoc = await FirebaseFirestore.instance
//         .collection("userDetails")
//         .doc(user.uid)
//         .get();

//     if (userDoc.exists) {
//       return UserHomeScreen();
//     }

//     final adminDoc = await FirebaseFirestore.instance
//         .collection("adminDetails")
//         .doc(user.uid)
//         .get();

//     if (adminDoc.exists) {
//       return AdminHomeScreen();
//     }
//     return LoginScreen();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder(
//       stream: roleBasedLogin().asStream(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Scaffold(body: Center(child: CircularProgressIndicator()));
//         }
//         if (snapshot.hasData) {
//           return snapshot.data!;
//         } else {
//           return LoginScreen();
//         }
//       },
//     );
//   }
// }
