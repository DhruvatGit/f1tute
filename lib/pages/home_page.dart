import 'package:f1tute/components/bottom_nav_bar.dart';
import 'package:f1tute/pages/cart_page.dart';
import 'package:f1tute/pages/shop_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _pages = [const ShopPage(), const CartPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: MyBottomNavBar(
        onTabChange: (index) => navigateBottomBar(index),
      ),
      appBar: AppBar(
        backgroundColor: Color(0xFFd90429),
        elevation: 0,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Icon(Icons.menu, color: Colors.white),
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      drawer: Drawer(
        backgroundColor: Color(0xFFedf2f4),
        child: Column(
          children: [
            SizedBox(height: 40),
            Container(
              height: 100,
              width: double.infinity,
              alignment: Alignment.center,
              child: OverflowBox(
                maxHeight: 400,
                maxWidth: 400,
                alignment: Alignment(0, -0.2),
                child: Image.asset(
                  'lib/images/logo.png',
                  height: 300,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Divider(color: Colors.black),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 30.0),
              child: ListTile(
                leading: Icon(Icons.home, color: Colors.black),
                title: Text(
                  'Home',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 30.0),
              child: ListTile(
                leading: Icon(Icons.info, color: Colors.black),
                title: Text(
                  'About',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.only(left: 30.0, bottom: 30),
              child: ListTile(
                leading: Icon(Icons.logout, color: Colors.black),
                title: Text(
                  'Logout',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: _pages[_selectedIndex],
    );
  }
}
