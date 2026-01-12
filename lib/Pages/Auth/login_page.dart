import 'package:flutter/material.dart';
import 'package:freshcery/Pages/Auth/SignUp_page.dart';
import 'package:freshcery/Pages/Auth/forgetpass_page.dart';
import 'package:freshcery/Pages/Auth/verify_pageLS.dart';
import 'package:freshcery/const/ThemeColor.dart';
import 'package:freshcery/Services/Api/userApi.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  UserApiHandler userApiHandler = UserApiHandler();
  late var user;
  bool _obscurePassword = true;

  void Login(String email, String password) async {
    user = await userApiHandler.loginUser(email: email, password: password);
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: FreshceryColors.primary,
          content: Text(
            "User not found or Wrong password!",
            style: TextStyle(color: FreshceryColors.background),
          ),
          duration: Duration(seconds: 5),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => VerifyPagels(user: user)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;

    // Calculate responsive values
    final horizontalPadding = size.width * 0.05;
    final verticalPadding = isPortrait
        ? size.height * 0.03
        : size.height * 0.01;
    final logoSize = isPortrait ? size.width * 0.4 : size.height * 0.3;
    final titleFontSize = isPortrait ? size.width * 0.08 : size.height * 0.05;
    final buttonWidth = size.width > 600 ? size.width * 0.4 : size.width * 0.8;
    final buttonHeight = size.height * 0.07;
    final inputFontSize = size.width * 0.04;
    final spacing = isPortrait ? size.height * 0.02 : size.height * 0.01;

    return Scaffold(
      backgroundColor: FreshceryColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: verticalPadding,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Logo with responsive sizing
                        Container(
                          width: logoSize,
                          height: logoSize,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage("assets/img/logo/avatar.jpg"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(height: spacing * 1.5),
                        // Title
                        Text(
                          "Log In",
                          style: TextStyle(
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.bold,
                            color: FreshceryColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: spacing * 1.5),
                        // Email field
                        _buildInputField(
                          controller: _emailController,
                          hintText: "Email Address",
                          icon: Icons.email,
                          keyboardType: TextInputType.emailAddress,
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
                          fontSize: inputFontSize,
                        ),
                        SizedBox(height: spacing),
                        // Password field
                        _buildInputField(
                          controller: _passwordController,
                          hintText: "Password",
                          icon: Icons.lock,
                          obscureText: _obscurePassword,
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
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            if (value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }
                            return null;
                          },
                          fontSize: inputFontSize,
                        ),
                        SizedBox(height: spacing),
                        // Forgot password
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ForgetpassPage(),
                                ),
                              );
                            },
                            child: Text(
                              "Forgot Password?",
                              style: TextStyle(
                                color: FreshceryColors.info,
                                fontSize: inputFontSize,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: spacing * 1.5),
                        // Login button
                        SizedBox(
                          width: buttonWidth,
                          height: buttonHeight,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                Login(
                                  _emailController.text,
                                  _passwordController.text,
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
                              "Log in",
                              style: TextStyle(fontSize: inputFontSize * 1.2),
                            ),
                          ),
                        ),
                        SizedBox(height: spacing * 1.5),
                        // Sign up section
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have an account? ",
                              style: TextStyle(fontSize: inputFontSize),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SignupPage(),
                                ),
                              ),
                              child: Text(
                                "Sign Up",
                                style: TextStyle(
                                  color: FreshceryColors.info,
                                  fontSize: inputFontSize,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        // Add flexible space at the bottom for better centering
                        if (!isPortrait) Expanded(child: SizedBox()),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
    double? fontSize,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: FreshceryColors.grey300,
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.black45, fontSize: fontSize),
          icon: Icon(icon, color: Colors.black45),
          suffixIcon: suffixIcon,
        ),
        validator: validator,
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
