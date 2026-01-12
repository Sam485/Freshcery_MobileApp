import 'package:shared_preferences/shared_preferences.dart';

class Usersharedpref {
  static String userIdKey = "USERIDKEY";
  static String userNameKey = "USERNAMEKEY";
  static String userImageKey = "USERIMAGEKEY";
  static String userEmailKey = "USEREMAILKEY";

  Future<bool> saveUserId(int userId) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setInt(userIdKey, userId);
  }

  Future<int?> getUserId() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getInt(userIdKey);
  }

  Future<bool> saveUserEmail(String email)async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(userEmailKey, email);
  }
  Future<String?> getUserEmail()async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(userEmailKey);
  }

  Future<bool> saveNameKey(String userName) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(userNameKey, userName);
  }

  Future<String?> getUserName() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(userNameKey);
  }

  Future<bool> saveUserImage(String image) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(userImageKey, image);
  }

  Future<String?> getUserImage() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(userImageKey);
  }

  Future<void> removeUserPref() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.remove(userIdKey);
    await sharedPreferences.remove(userNameKey);
    await sharedPreferences.remove(userEmailKey);
    await sharedPreferences.remove(userImageKey);
  }
}
