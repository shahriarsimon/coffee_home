import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import '../constant/color.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String price;

  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Padding(
                padding: EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 8.0, top: 8.0),
                child: Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    height: 33,
                    width: 58,
                    decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                          Color(0XFF111111), Color(0XFF313131),
                        ]).withOpacity(0.3),
                        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(28), topRight: Radius.circular(16))
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.star,
                          color: Color(0XFFFBBE21),
                          size: 16,
                        ),
                        SizedBox(width: 3,),
                        Text(
                          "4.8",
                          style: GoogleFonts.sora(
                              textStyle: TextStyle(
                                color: Color(0XFFFFFFFF),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              )
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: 4,),
          Padding(
            padding: EdgeInsets.only(left: 8.0),
            child: Text(
              title,
              style: GoogleFonts.sora(
                textStyle: TextStyle(
                  color: Color(0XFF242424),
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          SizedBox(height: 3,),
          Padding(
            padding: EdgeInsets.only(left: 8.0),
            child: Text(
              subtitle,
              style: GoogleFonts.sora(
                textStyle: TextStyle(
                  color: Color(0XFFA2A2A2),
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          SizedBox(height: 11,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 8.0),
                child: Text(
                  price,
                  style: GoogleFonts.sora(
                    textStyle: TextStyle(
                      color: Color(0XFF050505),
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 8.0),
                child: Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                    color: Color(0XFFC67C4E),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.add,
                    color: Color(0XFFFFFFFF),
                    size: 16,
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}