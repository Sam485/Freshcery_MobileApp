import 'package:flutter/material.dart';
import 'package:freshcery/Model/userModel.dart';
import 'package:freshcery/Services/Api/userApi.dart';
import 'package:freshcery/Services/SharedPref/userSharedPref.dart';
import 'package:freshcery/const/ThemeColor.dart';

class AccountSettingsPage extends StatefulWidget {
  const AccountSettingsPage({super.key});

  @override
  State<AccountSettingsPage> createState() => _AccountSettingsPageState();
}

class _AccountSettingsPageState extends State<AccountSettingsPage> {
  final _formKey = GlobalKey<FormState>();
  Usersharedpref usersharedpref = Usersharedpref();
  UserApiHandler userApiHandler = UserApiHandler();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _fullnameController = TextEditingController();
  List<User> userdata = [];
  bool isLoading = true; // Add loading state
  User? currentUser; // Store the current user

  Future<void> getUserData() async {
    try {
      // Get all users
      userdata = await userApiHandler.getUsers();

      // Get current user ID
      var userId = await usersharedpref.getUserId();

      if (userId != null && userdata.isNotEmpty) {
        // Find the current user
        currentUser = userdata.firstWhere((user) => user.id == userId);

        // Update the form with user data
        if (mounted) {
          setState(() {
            _usernameController.text = currentUser?.username ?? '';
            _fullnameController.text = currentUser?.fullname ?? '';
            _emailController.text = currentUser?.email ?? '';
            _phoneController.text = currentUser?.phoneNumber?.toString() ?? '';
            isLoading = false;
          });
        }
      } else {
        // Handle case where user is not found
        if (mounted) {
          setState(() {
            isLoading = false;
          });
        }
      }
    } catch (e) {
      print("Error fetching user data: $e");
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    getUserData(); // This will handle both fetching and setting data
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _fullnameController.dispose();
    super.dispose();
  }

  void _saveChanges() async {
    User updateUser = new User(
      id: currentUser!.id,
      fullname: _fullnameController.text,
      email: _emailController.text,
      username: _usernameController.text,
      mypassword: currentUser!.mypassword,
      image: currentUser!.image,
      createdAt: currentUser!.createdAt,
    );
    currentUser = updateUser;
    var response = await userApiHandler.updateUser(
      id: currentUser!.id,
      user: currentUser!,
    );
    if (response.statusCode >= 200 && response.statusCode <= 299) {
      await usersharedpref.saveUserId(currentUser!.id);
      await usersharedpref.saveNameKey(currentUser!.username);
      await usersharedpref.saveUserEmail(currentUser!.email);
      await usersharedpref.saveUserImage(currentUser!.image);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Profile updated successfully',
            style: TextStyle(color: FreshceryColors.background),
          ),
          backgroundColor: FreshceryColors.primary,
        ),
      );
      Navigator.pop(context,true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'An Unknown Error Occured!',
            style: TextStyle(color: FreshceryColors.background),
          ),
          backgroundColor: FreshceryColors.error,
        ),
      );
    }
  }

  bool get _isFormValid {
    return _formKey.currentState?.validate() ?? false;
  }

  @override
  Widget build(BuildContext context) {
    // Show loading indicator while data is being fetched
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Account Settings'),
          backgroundColor: FreshceryColors.primary,
          foregroundColor: Colors.white,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final paddingValue = isSmallScreen ? 16.0 : 24.0;
    final avatarRadius = isSmallScreen ? 50.0 : 70.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Settings'),
        backgroundColor: FreshceryColors.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveChanges,
            tooltip: 'Save Changes',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(paddingValue),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          child: IntrinsicHeight(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Picture Section
                Center(
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: avatarRadius,
                        backgroundColor: Colors.grey.shade300,
                        backgroundImage: const AssetImage(
                          'assets/img/logo/avatar.jpg',
                        ),
                        // Fallback in case image fails to load
                        child: Icon(
                          Icons.person,
                          size: avatarRadius,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: FreshceryColors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.camera_alt, size: 20),
                            color: Colors.white,
                            onPressed: () {
                              // Change profile picture
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Form Section
                _buildFormSection(isSmallScreen),

                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 16),

                // Settings Options
                _buildSettingsOptions(isSmallScreen),

                const SizedBox(height: 24),

                // Action Buttons
                _buildActionButtons(isSmallScreen),

                const SizedBox(height: 16),
                _buildDeleteButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormSection(bool isSmallScreen) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _usernameController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter your Username";
              }
              return null;
            },
            decoration: InputDecoration(
              labelText: 'Username',
              prefixIcon: const Icon(Icons.person),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 16,
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _fullnameController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter your full name!";
              }
              return null;
            },
            decoration: InputDecoration(
              labelText: 'Full Name',
              prefixIcon: const Icon(Icons.person_pin),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 16,
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _emailController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter your email";
              }
              if (!RegExp(
                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
              ).hasMatch(value)) {
                return 'Please enter a valid email address';
              }
              return null;
            },
            decoration: InputDecoration(
              labelText: 'Email Address',
              prefixIcon: const Icon(Icons.email),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 16,
              ),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _phoneController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter your phone number";
              }
              return null;
            },
            decoration: InputDecoration(
              labelText: 'Phone Number',
              prefixIcon: const Icon(Icons.phone),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 16,
              ),
            ),
            keyboardType: TextInputType.phone,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsOptions(bool isSmallScreen) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.notifications),
          title: const Text('Notification Settings'),
          trailing: const Icon(Icons.arrow_forward_ios),
          contentPadding: EdgeInsets.zero,
          onTap: () {
            // Navigate to notification settings
          },
        ),
        const Divider(height: 1),
        ListTile(
          leading: const Icon(Icons.security),
          title: const Text('Privacy & Security'),
          trailing: const Icon(Icons.arrow_forward_ios),
          contentPadding: EdgeInsets.zero,
          onTap: () {
            // Navigate to privacy settings
          },
        ),
        const Divider(height: 1),
        ListTile(
          leading: const Icon(Icons.language),
          title: const Text('Language'),
          trailing: SizedBox(
            width: isSmallScreen ? 100 : 120,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: const [
                Text('English', style: TextStyle(color: Colors.grey)),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
          ),
          contentPadding: EdgeInsets.zero,
          onTap: () {
            // Change language
          },
        ),
      ],
    );
  }

  Widget _buildActionButtons(bool isSmallScreen) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              var check = _isFormValid;
              if (check == true) {
                _saveChanges();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: FreshceryColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Save Changes',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {
              // Change password
            },
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: BorderSide(color: Colors.grey.shade300),
            ),
            child: const Text(
              'Change Password',
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDeleteButton() {
    return Center(
      child: TextButton(
        onPressed: () {
          // Delete account
          _showDeleteAccountDialog();
        },
        child: const Text(
          'Delete Account',
          style: TextStyle(color: Colors.red, fontSize: 16),
        ),
      ),
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Account'),
          content: const Text(
            'Are you sure you want to delete your account? This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // Delete account logic
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
