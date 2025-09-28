import 'package:coffee_shop/page/bag_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:coffee_shop/page/home_screen.dart';
import 'package:coffee_shop/page/favourite_screen.dart';

import '../page/notification_screen.dart';


class BottomBarWidget extends StatefulWidget {
  const BottomBarWidget({super.key});

  @override
  State<BottomBarWidget> createState() => _BottomBarWidgetState();
}

class _BottomBarWidgetState extends State<BottomBarWidget> {
  int selectedScreen = 0;

  final List<Widget> screenList = [
    HomeScreen(),
    FavouriteScreen(),

    NotificationScreen(),
   BagScreen(),// Notification placeholder
  ];

  void onTabTapped( value) {
    setState(() {
      selectedScreen = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screenList[selectedScreen],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedScreen,
        onTap: onTabTapped,
        type: BottomNavigationBarType.fixed,
        items:  [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favourite',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.bag),
            label: 'Bag',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.bell),
            label: 'Notification',
          ),
        ],
      ),
    );
  }
}
