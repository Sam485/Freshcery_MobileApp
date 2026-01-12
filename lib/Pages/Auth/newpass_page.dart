import 'package:flutter/material.dart';
import 'package:freshcery/Model/userModel.dart';
import 'package:freshcery/Pages/Auth/login_page.dart';
import 'package:freshcery/const/ThemeColor.dart';
import 'package:freshcery/Services/Api/userApi.dart';

class NewpassPage extends StatefulWidget {
  final User user;
  const NewpassPage({super.key, required this.user});

  @override
  State<NewpassPage> createState() => _NewpassPageState();
}

class _NewpassPageState extends State<NewpassPage> {
  final _formKey = GlobalKey<FormState>();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;
  UserApiHandler userApiHandler = UserApiHandler();

  void updatePass() async {
    await userApiHandler.updatePassword(
      id: widget.user.id,
      password: _newPasswordController.text,
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;

    // Calculate responsive values
    final horizontalPadding = size.width * 0.05;
    final verticalPadding = isPortrait
        ? size.height * 0.02
        : size.height * 0.01;
    final logoSize = isPortrait ? size.width * 0.35 : size.height * 0.25;
    final titleFontSize = isPortrait ? size.width * 0.07 : size.height * 0.04;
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
                          "New Password",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.bold,
                            color: FreshceryColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: spacing),
                        // Description text
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: size.width * 0.1,
                          ),
                          child: Text(
                            "Please enter your new password.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: inputFontSize,
                              color: FreshceryColors.textPrimary,
                            ),
                          ),
                        ),
                        SizedBox(height: spacing * 2),
                        // New password input field
                        _buildInputField(
                          controller: _newPasswordController,
                          hintText: "New Password",
                          icon: Icons.lock_outline,
                          obscureText: _obscureNewPassword,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureNewPassword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.black45,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureNewPassword = !_obscureNewPassword;
                              });
                            },
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a new password';
                            }
                            if (value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }
                            return null;
                          },
                          fontSize: inputFontSize,
                        ),
                        SizedBox(height: spacing),
                        // Confirm password input field
                        _buildInputField(
                          controller: _confirmPasswordController,
                          hintText: "Confirm Password",
                          icon: Icons.lock,
                          obscureText: _obscureConfirmPassword,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirmPassword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.black45,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureConfirmPassword =
                                    !_obscureConfirmPassword;
                              });
                            },
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your password';
                            }
                            if (value != _newPasswordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                          fontSize: inputFontSize,
                        ),
                        SizedBox(height: spacing * 2),
                        // Submit button
                        SizedBox(
                          width: buttonWidth,
                          height: buttonHeight,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                updatePass();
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
                              "Submit",
                              style: TextStyle(fontSize: inputFontSize * 1.2),
                            ),
                          ),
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
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}
