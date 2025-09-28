import 'package:coffee_shop/widget/button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widget/bottom_bar_widget.dart';



class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          SizedBox(width: width, height: height),
          SizedBox(
            height: height*0.5 ,
            width: width,
             child: Image.asset("assets/image/start_page/start.png") ,

          ),
          Positioned(
            bottom: height * 0.05,
            child: SizedBox(
              width: width,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width*0.05),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Fall in Love with Coffee in Blissful Delight!",
                      style: GoogleFonts.sora(
                        fontSize: 35,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                     Gap(10),
                    Text(
                      "Welcome to our cozy coffee corner, where every cup is a delightful for you.",
                      style: GoogleFonts.sora(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: Colors.white70,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 30),
                     GestureDetector(
                       onTap: () {
                         Navigator.push(context, MaterialPageRoute(builder: (context) => BottomBarWidget()));
                       },
                         child: ButtonWidget(title: 'Get Started')),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
