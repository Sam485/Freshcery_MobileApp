import 'package:shared_preferences/shared_preferences.dart';

class Addresssharedpref {
  static String firstNameKey = "FIRSTNAMEKEY";
  static String lastNamekey = "LASTNAMEKEY";
  static String companyNameKey = "COMPANYNAMEKEY";
  static String addressKey = "ADDRESSKEY";
  static String townCityKey = "TOWNCITYKEY";
  static String stateCountryKey = "STATECOUNTRYKEY";
  static String postCodeKey = "POSTCODEKEY";
  static String emailKey = "EMAILKEY";
  static String phoneNumberKey = "PHONENUMBERKEY";
  static String orderNotesKey = "ORDERNOTEKEY";

  //firstname
  Future<bool> saveFirstName(String firstname) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(firstNameKey, firstname);
  }

  Future<String?> getFirstName() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(firstNameKey);
  }

  //lastName
  Future<bool> saveLastName(String lastname) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(lastNamekey, lastname);
  }

  Future<String?> getLastName() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(lastNamekey);
  }

  //companyname
  Future<bool> saveCompanyName(String companyName) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(companyNameKey, companyName);
  }

  Future<String?> getCompanyName() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(companyNameKey);
  }

  //address
  Future<bool> saveAddress(String address) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(addressKey, address);
  }

  Future<String?> getAddress() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(addressKey);
  }

  //towncity
  Future<bool> saveTownCity(String towncity) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(townCityKey, towncity);
  }

  Future<String?> getTownCity() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(townCityKey);
  }

  //statecountry
  Future<bool> saveStateCountry(String statecountry) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(stateCountryKey, statecountry);
  }

  Future<String?> getStateCountry() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(stateCountryKey);
  }

  //postcode
  Future<bool> savePostCode(String postcode) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(postCodeKey, postcode);
  }

  Future<String?> getPostCode() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(postCodeKey);
  }

  //emailaddress
  Future<bool> saveEmailAddress(String email) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(emailKey, email);
  }

  Future<String?> getEmailAddress() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(emailKey);
  }

  //phonenumber
  Future<bool> savePhoneNumber(String phonenumber) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(phoneNumberKey, phonenumber);
  }

  Future<String?> getPhoneNumber() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(phoneNumberKey);
  }

  //ordernotes
  Future<bool> saveOrderNote(String ordernotes) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(orderNotesKey, ordernotes);
  }

  Future<String?> getOrderNote() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(orderNotesKey);
  }
}
