import 'package:flutter/material.dart';
import 'package:freshcery/Model/userModel.dart';
import 'package:freshcery/Pages/Auth/login_page.dart';
import 'package:freshcery/const/ThemeColor.dart';
import 'package:freshcery/Services/Api/userApi.dart';

class VerifyPagesignup extends StatefulWidget {
  final int code;
  final String username;
  final String email;
  final String password;
  const VerifyPagesignup({
    super.key,
    required this.code,
    required this.username,
    required this.email,
    required this.password,
  });

  @override
  State<VerifyPagesignup> createState() => _VerifyPagesignupState();
}

class _VerifyPagesignupState extends State<VerifyPagesignup> {
  final _formKey = GlobalKey<FormState>();
  UserApiHandler userApiHandler = UserApiHandler();
  final List<TextEditingController> _codeControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());

  void checkVerificationCode() async {
    String code = "";
    for (int i = 0; i < _codeControllers.length; i++) {
      code += _codeControllers[i].text;
    }
    if (widget.code == int.parse(code)) {
      await userApiHandler.addUser(
        user: User(
          id: 0,
          fullname: "N/A",
          email: widget.email,
          username: widget.username,
          mypassword: widget.password,
          image: "user.png",
          createdAt: DateTime.now(),
        ),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(child: Text("Verification Code doesn't match!")),
          backgroundColor: FreshceryColors.primary,
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    // Set up focus nodes to move to next field
    for (int i = 0; i < _focusNodes.length; i++) {
      _focusNodes[i].addListener(() {
        if (!_focusNodes[i].hasFocus && i < _focusNodes.length - 1) {
          FocusScope.of(context).requestFocus(_focusNodes[i + 1]);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsive design
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 600;
    final isVerySmallScreen = size.width < 400;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: FreshceryColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: FreshceryColors.background,
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isVerySmallScreen
                ? 15
                : isSmallScreen
                ? 20
                : 30,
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
                      : size.width * 0.3,
                  height: isVerySmallScreen
                      ? size.width * 0.4
                      : isSmallScreen
                      ? size.width * 0.5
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
                  "Verify Email",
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
                    "Enter the 6-digit code sent to your email",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: isVerySmallScreen ? 16 : 18,
                      fontWeight: FontWeight.bold,
                      color: FreshceryColors.textPrimary,
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.04),
                // OTP input fields
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(6, (index) {
                    return Container(
                      width: isVerySmallScreen
                          ? 40
                          : isSmallScreen
                          ? 45
                          : 50,
                      height: isVerySmallScreen
                          ? 50
                          : isSmallScreen
                          ? 55
                          : 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: FreshceryColors.grey300,
                      ),
                      child: TextFormField(
                        controller: _codeControllers[index],
                        focusNode: _focusNodes[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        style: TextStyle(
                          fontSize: isVerySmallScreen ? 20 : 24,
                          fontWeight: FontWeight.bold,
                        ),
                        obscureText: true,
                        obscuringCharacter: '●',
                        decoration: InputDecoration(
                          counterText: "",
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                        onChanged: (value) {
                          if (value.length == 1 && index < 5) {
                            FocusScope.of(
                              context,
                            ).requestFocus(_focusNodes[index + 1]);
                          } else if (value.isEmpty && index > 0) {
                            FocusScope.of(
                              context,
                            ).requestFocus(_focusNodes[index - 1]);
                          }
                        },
                      ),
                    );
                  }),
                ),
                SizedBox(height: size.height * 0.04),
                // Resend code option
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Didn't receive the code? ",
                      style: TextStyle(
                        fontSize: isVerySmallScreen ? 14 : 16,
                        color: FreshceryColors.textPrimary,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Resend code functionality
                      },
                      child: Text(
                        "Resend",
                        style: TextStyle(
                          fontSize: isVerySmallScreen ? 14 : 16,
                          color: FreshceryColors.info,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: size.height * 0.04),
                // Verify button with responsive sizing
                SizedBox(
                  width: isSmallScreen ? size.width * 0.8 : size.width * 0.5,
                  height: isVerySmallScreen ? 50 : 60,
                  child: ElevatedButton(
                    onPressed: () {
                      // Check if all fields are filled
                      bool allFilled = _codeControllers.every(
                        (controller) => controller.text.isNotEmpty,
                      );
                      if (allFilled) {
                        checkVerificationCode();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Please enter the complete verification code',
                            ),
                          ),
                        );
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
                      "Verify",
                      style: TextStyle(fontSize: isVerySmallScreen ? 18 : 20),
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
    for (var controller in _codeControllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }
}
