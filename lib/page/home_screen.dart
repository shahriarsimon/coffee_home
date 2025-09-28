import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'caffe.dart';
 // Import the CaffeMocha page

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Category list
  List<String> items = ["All Coffee", "Machiato", "Latte", "Americano"];
  int selectedIndex = 0;

  // Product list
  List products = [
    {
      "image": "assets/image/home_page/mocha.png",
      "title": "Caffe Mocha",
      "subtitle": "Deep Foam",
      "price": "\$ 4.53",
    },
    {
      "image": "assets/image/home_page/flat_white.png",
      "title": "Flat White",
      "subtitle": "Espresso",
      "price": "\$ 3.53",
    },
    {
      "image": "assets/image/home_page/loving_warm.png",
      "title": "Mocha Fusi",
      "subtitle": "Ice/Hot",
      "price": "\$ 7.53",
    },
    {
      "image": "assets/image/home_page/black_coffee.png",
      "title": "Ceffee Panna",
      "subtitle": "Ice/Hot",
      "price": "\$ 5.53",
    }
  ];

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.98),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // Top gradient background
            Container(
              width: width,
              height: height / 2.9,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0XFF313131),
                    Color(0XFF111111),
                  ],
                ),
              ),
            ),

            // Content
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Location text
                Padding(
                  padding: EdgeInsets.only(left: 28, top: height * 0.1),
                  child: Text(
                    "Location",
                    style: GoogleFonts.sora(
                      textStyle: TextStyle(
                        color: Color(0xffA2A2A2),
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8),

                // Location Row
                Padding(
                  padding: EdgeInsets.only(left: 28),
                  child: Row(
                    children: [
                      Text(
                        "Bilzen, Tanjungbalai",
                        style: GoogleFonts.sora(
                          textStyle: TextStyle(
                            color: Color(0xffD8D8D8),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_down, color: Color(0xffD8D8D8)),
                    ],
                  ),
                ),
                SizedBox(height: 35),

                // Search bar + button
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 28),
                      child: Container(
                        height: height / 16,
                        width: width / 1.46,
                        decoration: BoxDecoration(
                          color: Color(0XFF2A2A2A),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: TextField(
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            prefixIcon: Icon(Icons.search, color: Colors.white),
                            hintText: "Search coffee",
                            hintStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                            contentPadding: EdgeInsets.only(top: 18),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 17),
                    Container(
                      height: height / 16,
                      width: width / 6.9,
                      decoration: BoxDecoration(
                        color: Color(0xffC67C4E),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Center(
                        child: Image.asset("assets/image/icons/Icon.png"),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 32),

                // Banner section
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      children: [
                        Image.asset(
                          "assets/image/home_page/banner.png",
                          fit: BoxFit.cover,
                          height: height / 6,
                          width: width / 1.16,
                        ),
                        Positioned(
                          top: height / 55,
                          left: width / 15,
                          child: Container(
                            height: height / 34.2,
                            width: width / 6.2,
                            decoration: BoxDecoration(
                              color: Color(0XFFED5151),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                "Promo",
                                style: GoogleFonts.sora(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30),

                // Category list
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: SizedBox(
                    height: 38,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        bool isSelected = index == selectedIndex;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                          child: Container(
                            margin: EdgeInsets.only(right: 22),
                            padding: EdgeInsets.symmetric(horizontal: 13, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Color(0xffC67C4E)
                                  : Color(0XFFEDEDED).withOpacity(0.5),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                items[index],
                                style: GoogleFonts.sora(
                                  textStyle: TextStyle(
                                    color: isSelected ? Colors.white : Color(0XFF313131),
                                    fontSize: 16,
                                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                SizedBox(height: 30),

                // Product grid with + button navigation
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: GridView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 23,
                      mainAxisSpacing: 36,
                      childAspectRatio: 3 / 4.6,
                    ),
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                                child: Stack(
                                  children: [
                                    Image.asset(
                                      products[index]["image"],
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                    // + icon navigation
                                    Positioned(
                                      right: 8,
                                      bottom: 8,
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => const CaffeMocha()),
                                          );
                                        },
                                        child: Container(
                                          height: 30,
                                          width: 30,
                                          decoration: BoxDecoration(
                                            color: Color(0xffC67C4E),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Icon(
                                            Icons.add,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    products[index]["title"],
                                    style: GoogleFonts.sora(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    products[index]["subtitle"],
                                    style: GoogleFonts.sora(
                                      fontSize: 13,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    products[index]["price"],
                                    style: GoogleFonts.sora(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: Color(0xffC67C4E),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 30),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
