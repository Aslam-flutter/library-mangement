import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:library_management/core/const/colors.dart';
import 'package:library_management/core/const/widgets.dart';
import 'package:library_management/core/services/auth_services.dart';
import 'package:library_management/model/auth_model.dart';
import 'package:library_management/view/auth/register_screen.dart';
import 'package:library_management/view/auth/splash_screen.dart';
import 'package:library_management/view_model/library_provider.dart';
import 'package:library_management/view_model/notification_provider.dart';

import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final emailCtr = TextEditingController();
  final passwordCtr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final loginProvider = Provider.of<LibararyProvider>(context);
    final notiProvider = Provider.of<NotificationProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      customText(
                        text: 'Welcome Back!',
                        fs: 24,
                        fw: FontWeight.bold,
                      ),
                      sh(6),
                      customText(
                        text: 'Login to continue',
                        fs: 18,
                        color: Colors.grey[600]!,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Image.asset(
                    'assets/images/image-in-login.jpeg',
                    width: 200,
                  ),
                ),
              ],
            ),
            sh(10),
            TextField(
              controller: emailCtr,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.mail_outline, color: Colors.black54),
                hint: customText(text: 'Email', color: Colors.black54),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey[400]!),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey[400]!),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            sh(16),
            TextField(
              controller: passwordCtr,
              obscureText: loginProvider.obscurePassword,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.lock_outline, color: Colors.black54),
                suffixIcon: IconButton(
                  onPressed: () {
                    loginProvider.togglePassword();
                  },
                  icon: Icon(
                    loginProvider.obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: Colors.black54,
                  ),
                ),
                hint: customText(text: 'Password', color: Colors.black54),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey[400]!),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey[400]!),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            sh(10),
            Align(
              alignment: Alignment.centerRight,
              child: customText(
                text: 'Forgot Password?',
                color: AppColors.primaryDark,
              ),
            ),
            sh(30),
            MaterialButton(
              height: 60,
              minWidth: double.infinity,
              color: AppColors.primaryDark,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              onPressed: () async {
                loginProvider.setLoading(true);
                AuthModel model = AuthModel(
                  email: emailCtr.text.trim(),
                  password: passwordCtr.text.trim(),
                );
                final userCred = await AuthServices().loginUser(model);
                if (userCred != null && userCred.user != null) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => AuthGate()),
                    (route) => false,
                  );

                  Future<void> saveFcmToken() async {
                    final user = FirebaseAuth.instance.currentUser;

                    if (user == null) return;

                    final token = await FirebaseMessaging.instance.getToken(
                      vapidKey:
                          "BDUiG0eQKCwFoHp4ZkQsalQaQ4W4d0zP0vqQKRH4gkMVROdNJ8MLk6SsmqFgRh_QKf3JSNX7iFIrDUYYiRx2Uv4",
                    );

                    if (token == null) return;

                    await FirebaseFirestore.instance
                        .collection("userDetails")
                        .doc(user.uid)
                        .update({"fcmToken": token});
                  }
                }
                loginProvider.setLoading(false);
              },
              child: loginProvider.isLoading == true
                  ? SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                  : customText(text: 'Login', color: AppColors.background),
            ),
            sh(26),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RegisterScreen()),
                );
              },
              child: Center(
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Don\'t have an account? ',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text: 'Register',
                        style: TextStyle(
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
