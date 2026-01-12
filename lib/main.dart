import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:freshcery/Pages/Auth/login_page.dart';
import 'package:freshcery/Pages/Navigator/bottomnav.dart';
import 'package:freshcery/Services/SharedPref/userSharedPref.dart';

void main() {
  // runApp(const MyApp());
  runApp(DevicePreview(builder: (context) => const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      home: FutureBuilder<String?>(
        future: Usersharedpref().getUserName(),
        builder: (context, snapshot) {
          // Show a loading indicator while waiting for the future to complete
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // If we have data, decide which page to show
          if (snapshot.hasData &&
              snapshot.data != null &&
              snapshot.data!.isNotEmpty) {
            return Bottomnav();
          } else {
            return LoginPage();
          }
        },
      ),
    );
  }
}
