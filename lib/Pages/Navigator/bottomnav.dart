import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:freshcery/const/ThemeColor.dart';
import 'package:freshcery/Pages/cart/cart_page.dart';
import 'package:freshcery/Pages/Home/home_page.dart';
import 'package:freshcery/Pages/profile/profile_page.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  late List<Widget> pages;

  late HomePage homePage;
  late CartPage cartPage;
  late ProfilePage profilePage;

  int currentTabIndex = 0;

  @override
  void initState() {
    homePage = HomePage();
    cartPage = CartPage();
    profilePage = ProfilePage();
    pages = [homePage, cartPage, profilePage];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 65,
        backgroundColor: Colors.transparent,
        color: FreshceryColors.primaryDark,
        animationDuration: Duration(milliseconds: 200),
        onTap: (value) {
          setState(() {
            currentTabIndex = value;
          });
        },
        items: [
          Icon(Icons.home_outlined, color: Colors.white),
          Icon(Icons.shopping_bag_outlined, color: Colors.white),
          Icon(Icons.person_outlined, color: Colors.white),
        ],
      ),
      body: pages[currentTabIndex],
    );
  }
}
