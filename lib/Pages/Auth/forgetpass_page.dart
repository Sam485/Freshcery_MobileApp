import 'package:flutter/material.dart';
import 'package:freshcery/Pages/Auth/verify_page.dart';
import 'package:freshcery/const/ThemeColor.dart';
import 'package:freshcery/Services/Api/userApi.dart';

class ForgetpassPage extends StatefulWidget {
  const ForgetpassPage({super.key});

  @override
  State<ForgetpassPage> createState() => _ForgetpassPageState();
}

class _ForgetpassPageState extends State<ForgetpassPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  UserApiHandler userApiHandler = UserApiHandler();

  void checkEmail() async {
    var user = await userApiHandler.forgetPass(email: _emailController.text);
    if (user != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => VerifyPage(user: user)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(child: Text("User not found!")),
          backgroundColor: FreshceryColors.primary,
          duration: Duration(seconds: 5),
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
            horizontal: isVerySmallScreen ? 15 : 20,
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
                      ? size.width * 0.5
                      : isSmallScreen
                      ? size.width * 0.6
                      : size.width * 0.3,
                  height: isVerySmallScreen
                      ? size.width * 0.5
                      : isSmallScreen
                      ? size.width * 0.6
                      : size.width * 0.3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(150),
                    child: Image.asset(
                      "assets/img/logo/avatar.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.03),
                // Title with responsive font size
                Text(
                  "Forgot Password",
                  textAlign: TextAlign.center,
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
                SizedBox(height: size.height * 0.03),
                // Description text with responsive font size and padding
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 10 : 30,
                  ),
                  child: Text(
                    "No problem! Enter your email address below and we will send you instructions for resetting your password.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: isVerySmallScreen ? 14 : 18,
                      fontWeight: FontWeight.bold,
                      color: FreshceryColors.textPrimary,
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.04),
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
                SizedBox(height: size.height * 0.04),
                // Send button with responsive sizing
                SizedBox(
                  width: isSmallScreen ? size.width * 0.8 : size.width * 0.5,
                  height: isVerySmallScreen ? 50 : 60,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        checkEmail();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: FreshceryColors.primary,
                      foregroundColor: FreshceryColors.background,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
                      "Send",
                      style: TextStyle(fontSize: isVerySmallScreen ? 18 : 20),
                    ),
                  ),
                ),
                // Back to login option
                SizedBox(height: size.height * 0.02),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Back to Login",
                    style: TextStyle(
                      fontSize: isVerySmallScreen ? 16 : 18,
                      color: FreshceryColors.primary,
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

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
}
