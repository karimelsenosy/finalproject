import 'dart:async';
import 'package:finalproject/CartPage.dart';
import 'package:finalproject/CategoryPage.dart';
import 'package:finalproject/ProfilePage.dart';
import 'package:finalproject/notification.dart';
import 'package:flutter/material.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  int _currentIndex = 0;
  late PageController _pageController;
  Timer? _timer;
  int _offerCurrentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_offerCurrentIndex < 2) {
        _offerCurrentIndex++;
      } else {
        _offerCurrentIndex = 0;
      }

      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _offerCurrentIndex,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeIn,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _showBookDetails(BuildContext context, String title, String price, String image) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(image, height: 220, fit: BoxFit.contain),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const Icon(Icons.favorite, color: Color(0xff54408C)),
                ],
              ),
              const Text(
                "GoodDay",
                style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 10),
              const Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac. Nibh et sed ac, eget malesuada.",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 20),
              const Text("Review", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Row(
                children: [
                  ...List.generate(4, (index) => const Icon(Icons.star, color: Colors.amber, size: 20)),
                  const Icon(Icons.star, color: Colors.grey, size: 20),
                  const SizedBox(width: 8),
                  const Text("(4.0)", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 25),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.remove, size: 20),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: Text("1", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                        Icon(Icons.add_circle, color: Color(0xff54408C), size: 24),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Text(
                    price,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xff54408C)),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff54408C),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      child: const Text("Continue shopping", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffF7F7F9),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      child: const Text("View cart", style: TextStyle(color: Color(0xff54408C), fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.search),
        title: const Text(
          "Home",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 20,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => notifiction()),
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          decoration: const BoxDecoration(color: Colors.white),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 200,
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _offerCurrentIndex = index;
                    });
                  },
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                      child: Container(
                        height: 146,
                        width: 327,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Special Offer",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Text(
                                  "Discount 25%",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xff6C5DD3),
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  child: TextButton(
                                    onPressed: () {},
                                    child: const Text(
                                      "Order Now",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Image.asset(
                              "assets/images/apollo.png",
                              height: 130,
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Top of Week ",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "See all ",
                            style: TextStyle(
                              color: Colors.deepPurple,
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () => _showBookDetails(context, "The Kite Runner", "\$14.99", "assets/images/kitRunner.png"),
                              child: Column(
                                children: [
                                  Image.asset("assets/images/kitRunner.png"),
                                  const Text(
                                    "The Kite Runner",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    "\$14.99",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.deepPurple,
                                    ),
                                    textAlign: TextAlign.start,
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _showBookDetails(context, "The Kite Runner", "\$14.99", "assets/images/subtle.png"),
                              child: Column(
                                children: [
                                  Image.asset("assets/images/subtle.png"),
                                  const Text(
                                    "The Kite Runner",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    "\$14.99",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.deepPurple,
                                    ),
                                    textAlign: TextAlign.start,
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _showBookDetails(context, "The Kite Runner", "\$14.99", "assets/images/suntz.png"),
                              child: Column(
                                children: [
                                  Image.asset("assets/images/suntz.png"),
                                  const Text(
                                    "The Kite Runner",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    "\$14.99",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.deepPurple,
                                    ),
                                    textAlign: TextAlign.start,
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _showBookDetails(context, "The Kite Runner", "\$14.99", "assets/images/kitRunner.png"),
                              child: Column(
                                children: [
                                  Image.asset("assets/images/kitRunner.png"),
                                  const Text(
                                    "The Kite Runner",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    "\$14.99",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.deepPurple,
                                    ),
                                    textAlign: TextAlign.start,
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _showBookDetails(context, "The Kite Runner", "\$14.99", "assets/images/subtle.png"),
                              child: Column(
                                children: [
                                  Image.asset("assets/images/subtle.png"),
                                  const Text(
                                    "Subtle",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    "\$14.99",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.deepPurple,
                                    ),
                                    textAlign: TextAlign.start,
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _showBookDetails(context, "The Kite Runner", "\$14.99", "assets/images/suntz.png"),
                              child: Column(
                                children: [
                                  Image.asset("assets/images/suntz.png"),
                                  const Text(
                                    "The Kite Runner",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    "\$14.99",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.deepPurple,
                                    ),
                                    textAlign: TextAlign.start,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10,),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 15),
                    child: Text(
                      "Best Vendors ",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 15),
                    child: Text(
                      "See all ",
                      style: TextStyle(
                        color: Colors.deepPurple,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],

              ),
              Column(

                children: [
                  SingleChildScrollView(scrollDirection:
                    Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 80,
                          width: 80,
                          decoration: const BoxDecoration(
                            color: Color(0xffFAFAFA),
                          ),
                          child: Image.asset("assets/images/ws.png"),

                        ),
                        const SizedBox(width: 8,),
                        Container(
                          height: 80,
                          width: 80,
                          decoration: const BoxDecoration(
                            color: Color(0xffFAFAFA),
                          ),
                          child: Image.asset("assets/images/ku.png"),

                        ),
                        const SizedBox(width: 8,),
                        Container(
                          height: 80,
                          width: 80,
                          decoration: const BoxDecoration(
                            color: Color(0xffFAFAFA),
                          ),
                          child: Image.asset("assets/images/good.png"),

                        ),
                        const SizedBox(width: 8,),
                        Container(
                          height: 80,
                          width: 80,
                          decoration: const BoxDecoration(
                            color: Color(0xffFAFAFA),
                          ),
                          child: Image.asset("assets/images/cr.png"),

                        ),
                        const SizedBox(width: 8,),
                        Container(
                          height: 80,
                          width: 80,
                          decoration: const BoxDecoration(
                            color: Color(0xffFAFAFA),
                          ),
                          child: Image.asset("assets/images/ws.png"),

                        ),
                        const SizedBox(width: 8,),
                        Container(
                          height: 80,
                          width: 80,
                          decoration: const BoxDecoration(
                            color: Color(0xffFAFAFA),
                          ),
                          child: Image.asset("assets/images/ku.png"),

                        ),
                        const SizedBox(width: 8,),
                        Container(
                          height: 80,
                          width: 80,
                          decoration: const BoxDecoration(
                            color: Color(0xffFAFAFA),
                          ),
                          child: Image.asset("assets/images/good.png"),

                        ),
                        const SizedBox(width: 8,),
                        Container(
                          height: 80,
                          width: 80,
                          decoration: const BoxDecoration(
                            color: Color(0xffFAFAFA),
                          ),
                          child: Image.asset("assets/images/cr.png"),

                        ),
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(height: 10,),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 15),
                    child: Text(
                      "Authors ",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 15),
                    child: Text(
                      "See all ",
                      style: TextStyle(
                        color: Colors.deepPurple,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],

              ),
              SingleChildScrollView( scrollDirection:Axis.horizontal ,
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 100,
                          child: Image.asset("assets/images/john.png"),
                        ),
                        const Text("John Freeman",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20),),
                        const Text("Writer",style: TextStyle(color: Colors.grey,fontSize: 18,fontWeight: FontWeight.w600),)

                      ],
                    ),
                    const SizedBox(width: 8,),
                    Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 100,
                          child: Image.asset("assets/images/richard.png"),
                        ),
                        const Text("Richard Perston",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20),),
                        const Text("Writer",style: TextStyle(color: Colors.grey,fontSize: 18,fontWeight: FontWeight.w600),)

                      ],
                    ),
                    const SizedBox(width: 8,),
                    Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 100,
                          child: Image.asset("assets/images/Abrahman.png"),
                        ),
                        const Text("Abrahman",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20),),
                        const Text("Writer",style: TextStyle(color: Colors.grey,fontSize: 18,fontWeight: FontWeight.w600),)

                      ],
                    ),
                    Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 100,
                          child: Image.asset("assets/images/john.png"),
                        ),
                        const Text("John Freeman",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20),),
                        const Text("Writer",style: TextStyle(color: Colors.grey,fontSize: 18,fontWeight: FontWeight.w600),)

                      ],
                    ),
                    const SizedBox(width: 8,),
                    Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 100,
                          child: Image.asset("assets/images/richard.png"),
                        ),
                        const Text("Richard Perston",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20),),
                        const Text("Writer",style: TextStyle(color: Colors.grey,fontSize: 18,fontWeight: FontWeight.w600),)

                      ],
                    ),
                    const SizedBox(width: 8,),
                    Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 100,
                          child: Image.asset("assets/images/Abrahman.png"),
                        ),
                        const Text("Abrahman",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20),),
                        const Text("Writer",style: TextStyle(color: Colors.grey,fontSize: 18,fontWeight: FontWeight.w600),)

                      ],
                    ),
                  ],
                ),
              )

            ],

          ),
        ),


      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });

          if (index == 0) {
            // Home (already here)
          } else if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const Categorypage()));
          } else if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const Cartpage()));
          } else if (index == 3) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const Profilepage()));
          }
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),

    );

  }

}
