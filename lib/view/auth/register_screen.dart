import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:library_management/core/const/colors.dart';
import 'package:library_management/core/const/widgets.dart';
import 'package:library_management/core/services/auth_services.dart';
import 'package:library_management/core/services/cloud_services.dart';
import 'package:library_management/core/services/generate_id_service.dart';
import 'package:library_management/model/add_details_model.dart';
import 'package:library_management/model/auth_model.dart';
import 'package:library_management/view/auth/login_screen.dart';
import 'package:library_management/view_model/library_provider.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameCtr = TextEditingController();

  final emailCtr = TextEditingController();

  final passwordCtr = TextEditingController();

  String selectedRole = 'User';

  List<String> roles = ['User', 'Admin'];

  @override
  Widget build(BuildContext context) {
    final registerProvider = Provider.of<LibararyProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        onRefresh: () async {},
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back),
                ),
                sh(20),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customText(
                      text: 'Create Account',
                      fs: 24,
                      fw: FontWeight.bold,
                    ),
                    sh(6),
                    customText(
                      text: 'Fill the details to get started',
                      fs: 18,
                      color: Colors.black54,
                    ),
                  ],
                ),
                sh(24),
                TextField(
                  controller: nameCtr,
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Icons.person_outline,
                      color: Colors.black54,
                    ),
                    hint: customText(text: 'Full Name', color: Colors.black54),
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
                  obscureText: registerProvider.obscurePassword,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock_outline, color: Colors.black54),
                    suffixIcon: IconButton(
                      onPressed: () {
                        registerProvider.togglePassword();
                      },
                      icon: Icon(
                        registerProvider.obscurePassword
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
                sh(20),
                customText(text: 'Role', color: Colors.black54),
                sh(6),
                Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[400]!),
                  ),
                  child: Center(
                    child: DropdownButtonFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderSide: BorderSide.none),
                      ),
                      value: selectedRole,
                      items: roles.map((e) {
                        return DropdownMenuItem(
                          value: e,
                          child: Text(
                            e,
                            style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedRole = value!;
                        });
                      },
                    ),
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
                    registerProvider.setLoading(true);
                    AuthModel model = AuthModel(
                      email: emailCtr.text.trim(),
                      password: passwordCtr.text.trim(),
                    );
                    final userCred = await AuthServices().registerUser(model);
                    if (userCred != null && userCred.user != null) {
                      AddDetailsModel model = AddDetailsModel(
                        name: nameCtr.text.trim(),
                        email: emailCtr.text.trim(),
                        uid: userCred.user!.uid,
                        createdAt: FieldValue.serverTimestamp(),
                        isActive: 1,
                      );
                      if (selectedRole == 'User') {
                        final libraryId = await GenerateIdService()
                            .generateLibraryId();
                        model.libraryId = libraryId.toString();
                        // log(model.libraryId.toString());
                        await CloudServices().addUserDetails(
                          model,
                          model.uid.toString(),
                        );
                      }
                      if (selectedRole == 'Admin') {
                        await CloudServices().addAdminDetails(
                          AddDetailsModel(
                            name: nameCtr.text.trim(),
                            email: emailCtr.text.trim(),
                            uid: userCred.user!.uid,
                          ),
                          model.uid.toString(),
                        );
                      }
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                        (route) => false,
                      );
                    }
                    registerProvider.setLoading(false);
                  },
                  child: registerProvider.isLoading
                      ? SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(color: Colors.white),
                        )
                      : customText(
                          text: 'Sign Up',
                          color: AppColors.background,
                        ),
                ),
                sh(26),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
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
                            text: 'Login',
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
        ),
      ),
    );
  }
}
