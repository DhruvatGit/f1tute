import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShopPage  extends StatefulWidget {
  const ShopPage ({super.key});

  @override
  State<ShopPage > createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage > {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Padding(
          padding: const EdgeInsets.only(top: 15),
          child: Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.symmetric(horizontal: 25,vertical: 8),
            decoration: BoxDecoration(
              color: Color(0xFF2b2d42),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Search car',
                  style: GoogleFonts.inter(
                    color: Color(0xFFFFFFFF),
                    fontSize: 13,
                  ),
                  ),
                  Icon(
                    Icons.search,
                    color: Colors.white,
                  )
                ],
              ),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20, top: 10, bottom: 20),
          child: Text('\"If you no longer go for a gap that exists, you\'re no longer a racing driver. ~ Ayrton Senna\"',
          textAlign: TextAlign.center,
          style: GoogleFonts.playfairDisplay(
            fontSize: 12.5,
          ),),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Hot Picks 🔥',
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 25,
          
              ),
              ),
              Text('See all ',
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Colors.blue
              ),)
            ],
          ),
        ),

        SizedBox(height: 10,)

        

      ],


    );
  }
}