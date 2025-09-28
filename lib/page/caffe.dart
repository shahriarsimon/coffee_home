import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Svg support
import 'package:coffee_shop/page/home_screen.dart'; // HomeScreen import

class CaffeMocha extends StatefulWidget {
  const CaffeMocha({super.key});

  @override
  State<CaffeMocha> createState() => _CaffeMochaState();
}

class _CaffeMochaState extends State<CaffeMocha> {
  String selectedSize = "M";

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.98),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 26, top: 100, right: 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const HomeScreen()),
                        );
                      },
                      child:  Icon(
                        Icons.keyboard_arrow_left,
                        size: 30,
                      ),
                    ),
                    Text(
                      "Detail",
                      style: GoogleFonts.sora(
                        textStyle:  TextStyle(
                          color: Color(0XFF242424),
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SvgPicture.asset(
                      "assets/image/icons/fav.png",
                      height: 25,
                      width: 25,
                    ),
                  ],
                ),
              ),
               SizedBox(height: 30),
              // Product Image
              Image.asset(
                "assets/image/home_page/mocha.png",
                fit: BoxFit.cover,
                width: width / 1.13,
              ),
               SizedBox(height: 20),
              Text(
                "Caffe Mocha",
                style: GoogleFonts.sora(
                  textStyle:  TextStyle(
                    color: Color(0XFF242424),
                    fontSize: 23,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
               SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Ice/Hot",
                    style: GoogleFonts.sora(
                      textStyle:  TextStyle(
                        color: Color(0XFFA2A2A2),
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          color:  Color(0XFFEDEDED).withOpacity(0.6),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Image.asset(
                          "assets/image/home_page/d.png",
                        ),
                      ),
                       SizedBox(width: 13),
                      Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          color:  Color(0XFFEDEDED).withOpacity(0.6),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Image.asset(
                          "assets/image/home_page/quality.png",
                        ),
                      ),
                        SizedBox(width: 13),
                      Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          color:  Color(0XFFEDEDED).withOpacity(0.6),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Image.asset(
                          "assets/image/home_page/milk.png",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
               SizedBox(height: 10),
              // Rating
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                   Icon(
                    Icons.star,
                    color: Color(0XFFFBBE21),
                    size: 28,
                  ),
                   SizedBox(width: 4),
                  Text(
                    "4.8",
                    style: GoogleFonts.sora(
                      textStyle:  TextStyle(
                        color: Color(0XFF2A2A2A),
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                   SizedBox(width: 3),
                  Padding(
                    padding:  EdgeInsets.only(top: 1),
                    child: Text(
                      "(230)",
                      style: GoogleFonts.sora(
                        textStyle:  TextStyle(
                          color: Color(0XFFA2A2A2),
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
               SizedBox(height: 15),
              Divider(
                color: Colors.grey.withOpacity(0.3),
                thickness: 1,
                indent: 22,
                endIndent: 22,
              ),
               SizedBox(height: 15),
              // Description
              Text(
                "Description",
                style: GoogleFonts.sora(
                  textStyle:  TextStyle(
                    color: Color(0XFF242424),
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
               SizedBox(height: 13),
              Text.rich(
                TextSpan(
                  text:
                  "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk the fo.. ",
                  style: GoogleFonts.sora(
                    textStyle:  TextStyle(
                      color: Color(0XFFA2A2A2),
                      fontSize: 17,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  children: [
                    TextSpan(
                      text: "Read More",
                      style: GoogleFonts.sora(
                        textStyle:  TextStyle(
                          color: Color(0XFFC67C4E),
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
               SizedBox(height: 15),
              Text(
                "Size",
                style: GoogleFonts.sora(
                  textStyle:  TextStyle(
                    color: Color(0XFF242424),
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
               SizedBox(height: 16),
              // Size Selector
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // S
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedSize = "S";
                      });
                    },
                    child: Container(
                      height: 49,
                      width: width / 3.8,
                      decoration: BoxDecoration(
                        color: selectedSize == "S"
                            ?  Color(0XFFC67C4E).withOpacity(0.1)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: selectedSize == "S"
                              ?  Color(0XFFC67C4E)
                              : Colors.grey.withOpacity(0.3),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "S",
                          style: GoogleFonts.sora(
                            color: selectedSize == "S"
                                ?  Color(0XFFC67C4E)
                                :  Color(0XFF242424),
                            fontSize: 19,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // M
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedSize = "M";
                      });
                    },
                    child: Container(
                      height: 49,
                      width: width / 3.8,
                      decoration: BoxDecoration(
                        color: selectedSize == "M"
                            ?  Color(0XFFC67C4E).withOpacity(0.1)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: selectedSize == "M"
                              ?  Color(0XFFC67C4E)
                              : Colors.grey.withOpacity(0.3),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "M",
                          style: GoogleFonts.sora(
                            color: selectedSize == "M"
                                ?  Color(0XFFC67C4E)
                                :  Color(0XFF242424),
                            fontSize: 19,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // L
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedSize = "L";
                      });
                    },
                    child: Container(
                      height: 49,
                      width: width / 3.8,
                      decoration: BoxDecoration(
                        color: selectedSize == "L"
                            ?  Color(0XFFC67C4E).withOpacity(0.1)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: selectedSize == "L"
                              ?  Color(0XFFC67C4E)
                              : Colors.grey.withOpacity(0.3),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "L",
                          style: GoogleFonts.sora(
                            color: selectedSize == "L"
                                ?  Color(0XFFC67C4E)
                                :  Color(0XFF242424),
                            fontSize: 19,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
               SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
