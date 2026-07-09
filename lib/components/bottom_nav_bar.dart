import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MyBottomNavBar extends StatelessWidget {

  final void Function(int)? onTabChange;

  const MyBottomNavBar({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 25.0),
        child: GNav(
        
          color: Colors.black,
          activeColor: Colors.white,
          tabActiveBorder: Border.all(color: Colors.grey.shade50),
          tabBackgroundColor: Color(0xFF2b2d42),
          mainAxisAlignment: MainAxisAlignment.center,
          tabBorderRadius: 30,

          onTabChange: (value) => onTabChange!(value),
        
          tabs: [
            GButton(icon: Icons.home, text: ' Shop'),
            GButton(icon: Icons.star_border_outlined, text: ' Favourites'),
          ],
        ),
      ),
    );
  }
}
