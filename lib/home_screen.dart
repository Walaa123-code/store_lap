import 'package:flutter/material.dart';
import 'package:product_laptop/features/cart/view/screen/cart_screen.dart';
import 'package:product_laptop/features/favorite/view/screen/favorite_screen.dart';
import 'package:product_laptop/features/home_lab/view/screen/home_lab.dart';
import 'package:product_laptop/features/profile/view/screen/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  List<Widget> screenApp = [
    HomeLab(),
    FavoriteScreen(),
    CartScreen(),
    ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(canvasColor: Color(0xabc7d5d1)),
          child: BottomNavigationBar(
              selectedItemColor: Colors.teal,
              unselectedItemColor: Colors.black,
              currentIndex: currentIndex,
              onTap: (value) {
                setState(() {
                  currentIndex = value;
                });
              },
              items: [
                BottomNavigationBarItem(
                    icon: Icon(
                      Icons.home_filled,
                      size: 25,
                    ),
                    label: "Home"),
                BottomNavigationBarItem(
                    icon: Icon(
                      Icons.favorite_border_sharp,
                      size: 25,
                    ),
                    label: "Favorite"),
                BottomNavigationBarItem(
                    icon: Icon(
                      Icons.shopping_cart_outlined,
                      size: 25,
                    ),
                    label: "Cart"),
                BottomNavigationBarItem(
                    icon: Icon(
                      Icons.person,
                      size: 25,
                    ),
                    label: "Account"),
              ])),

      body: screenApp[currentIndex],
    );
  }
}
