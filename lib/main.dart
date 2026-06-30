import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:library_management/firebase_options.dart';
import 'package:library_management/view/auth/splash_screen.dart';
import 'package:library_management/view_model/drop_down_provider.dart';
import 'package:library_management/view_model/library_provider.dart'; // Verify spelling of this file
import 'package:library_management/view_model/notification_provider.dart';
import 'package:library_management/view_model/search_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        // Ensure this class name exactly matches your LibraryProvider file declaration
        ChangeNotifierProvider(create: (context) => LibararyProvider()),
        ChangeNotifierProvider(create: (context) => DropDownProvider()),
        ChangeNotifierProvider(create: (context) => NotificationProvider()),
        ChangeNotifierProvider(create: (context) => SearchProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
