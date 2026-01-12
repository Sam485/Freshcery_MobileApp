import 'dart:math';

import 'package:flutter/material.dart';
import 'package:freshcery/Pages/Auth/login_page.dart';
import 'package:freshcery/Pages/Auth/verify_pageSignUp.dart';
import 'package:freshcery/const/ThemeColor.dart';
import 'package:freshcery/Services/Api/userApi.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  UserApiHandler userApiHandler = UserApiHandler();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  void sentEmail() async {
    Random random = Random();
    int code = random.nextInt(1000000);
    var result = await userApiHandler.sentEmail(
      email: _emailController.text,
      code: code,
    );
    if (result == true) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => VerifyPagesignup(
            code: code,
            username: _usernameController.text,
            email: _emailController.text,
            password: _passwordController.text,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(child: Text("Email doesn't exists!")),
          backgroundColor: FreshceryColors.primary,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsive design
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 600;
    final isVerySmallScreen = size.width < 400;

    return Scaffold(
      backgroundColor: FreshceryColors.background,
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isVerySmallScreen
                ? 15
                : isSmallScreen
                ? 20
                : 30,
            vertical: isVerySmallScreen ? 20 : 50,
          ),
          width: size.width,
          height: size.height,
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo image with responsive sizing
                Container(
                  width: isVerySmallScreen
                      ? size.width * 0.4
                      : isSmallScreen
                      ? size.width * 0.5
                      : size.width * 0.2,
                  height: isVerySmallScreen
                      ? size.width * 0.4
                      : isSmallScreen
                      ? size.width * 0.5
                      : size.width * 0.2,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(150),
                    child: Image.asset(
                      "assets/img/logo/avatar.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                // Title with responsive font size
                Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: isVerySmallScreen
                        ? 30
                        : isSmallScreen
                        ? 40
                        : 50,
                    fontWeight: FontWeight.bold,
                    color: FreshceryColors.textPrimary,
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                // Email input field
                Container(
                  padding: EdgeInsets.all(isVerySmallScreen ? 8 : 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: FreshceryColors.grey300,
                  ),
                  child: TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Email Address",
                      hintStyle: TextStyle(
                        color: Colors.black45,
                        fontSize: isVerySmallScreen ? 16 : 18,
                      ),
                      icon: Icon(Icons.email, color: Colors.black45),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email address';
                      }
                      if (!RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      ).hasMatch(value)) {
                        return 'Please enter a valid email address';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                // Email input field
                Container(
                  padding: EdgeInsets.all(isVerySmallScreen ? 8 : 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: FreshceryColors.grey300,
                  ),
                  child: TextFormField(
                    controller: _usernameController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Username",
                      hintStyle: TextStyle(
                        color: Colors.black45,
                        fontSize: isVerySmallScreen ? 16 : 18,
                      ),
                      icon: Icon(Icons.person, color: Colors.black45),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Username';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                // Password input field
                Container(
                  padding: EdgeInsets.all(isVerySmallScreen ? 8 : 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: FreshceryColors.grey300,
                  ),
                  child: TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Password",
                      hintStyle: TextStyle(
                        color: Colors.black45,
                        fontSize: isVerySmallScreen ? 16 : 18,
                      ),
                      icon: Icon(Icons.lock, color: Colors.black45),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.black45,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                // Confirm password input field
                Container(
                  padding: EdgeInsets.all(isVerySmallScreen ? 8 : 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: FreshceryColors.grey300,
                  ),
                  child: TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: _obscureConfirmPassword,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Confirm Password",
                      hintStyle: TextStyle(
                        color: Colors.black45,
                        fontSize: isVerySmallScreen ? 16 : 18,
                      ),
                      icon: Icon(Icons.lock_outline, color: Colors.black45),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureConfirmPassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.black45,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: size.height * 0.03),
                // Sign up button with responsive sizing
                SizedBox(
                  width: isSmallScreen ? size.width * 0.8 : size.width * 0.5,
                  height: isVerySmallScreen ? 50 : 60,
                  child: ElevatedButton(
                    onPressed: () {
                      sentEmail();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: FreshceryColors.primary,
                      foregroundColor: FreshceryColors.background,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
                      "Sign up",
                      style: TextStyle(fontSize: isVerySmallScreen ? 18 : 20),
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                // Login section
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
                      style: TextStyle(fontSize: isVerySmallScreen ? 16 : 18),
                    ),
                    SizedBox(width: 5),
                    GestureDetector(
                      onTap: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      ),
                      child: Text(
                        "Log in",
                        style: TextStyle(
                          color: FreshceryColors.info,
                          fontSize: isVerySmallScreen ? 16 : 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}
