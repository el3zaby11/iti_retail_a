import 'package:flutter/material.dart';
import 'package:iti/cart_screen/cart_screen.dart';
import 'package:iti/categories_screen/categories_screen.dart';
import 'package:iti/home_screen/home_screen.dart';
import 'package:iti/order_screen/order_screen.dart';
import 'package:iti/profile_screen/profile_screen.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int currentindex = 0;
  List<Widget> screens =[
    HomeScreen(),
  CategoriesScreen(),
  CartScreen(),
    OrderScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:screens[currentindex],
      bottomNavigationBar:BottomNavigationBar(
          items:[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Shop',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.search),
                label: 'Explore'),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart),
                label: 'Cart'),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_bag),
                label: 'Orders'),
            BottomNavigationBarItem(icon: Icon(Icons.person),
                label: 'Account'),
],
          currentIndex: currentindex,
          onTap:(value) {
            setState(() {
              currentindex =value;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Color(0xffFF5E00),
          unselectedItemColor: Color(0xff6D3805),

       
          
      ) ,
    );
  }
}
