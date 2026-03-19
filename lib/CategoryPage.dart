import 'package:finalproject/CartPage.dart';
import 'package:finalproject/ProfilePage.dart';
import 'package:finalproject/home.dart';
import 'package:finalproject/notification.dart';
import 'package:flutter/material.dart';

class Categorypage extends StatefulWidget {
  const Categorypage({super.key});

  @override
  State<Categorypage> createState() => _Categorypage();
}

class _Categorypage extends State<Categorypage> {
  int _currentIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.search, color: Colors.black),
        title: const Text(
          "Category",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>notifiction()));
            },
            icon: const Icon(Icons.notifications_none, color: Colors.black),
          ),
        ],
      ),
      body: Column(
        children: [
          /// 1. Horizontal Category Selector
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _CategoryTab(title: "All", isActive: true),
                  _CategoryTab(title: "Novels"),
                  _CategoryTab(title: "Self Love"),
                  _CategoryTab(title: "Science"),
                  _CategoryTab(title: "Romantic"),
                ],
              ),
            ),
          ),

          /// 2. Book Grid
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(20),
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: 0.65, // Adjust this to match your image heights
              children: const [
                _BookItem(
                  title: "The Da vinci Code",
                  price: "\$19.99",
                  image: "assets/images/fisher.png",
                ),
                _BookItem(
                  title: "Carrie Fisher",
                  price: "\$27.12",
                  image: "assets/images/Realfisher.png",
                ),
                _BookItem(
                  title: "The Good Sister",
                  price: "\$27.12",
                  image: "assets/images/sis.png",
                ),
                _BookItem(
                  title: "The Waiting",
                  price: "\$27.12",
                  image: "assets/images/thewaiting.png",

                ),
                _BookItem(title: "Where Are You ", price: "\$19,99", image: "assets/images/wh.png"),
                _BookItem(title: "Bright Voung", price: "\$29,99", image: "assets/images/bright.png")
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == _currentIndex) return;
          setState(() {
            _currentIndex = index;
          });

          if (index == 0) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const home()));
          } else if (index == 2) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Cartpage()));
          } else if (index == 3) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Profilepage()));
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xff54408C),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}


class _CategoryTab extends StatelessWidget {
  final String title;
  final bool isActive;
  const _CategoryTab({required this.title, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 25),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              color: isActive ? Colors.black : Colors.grey,
            ),
          ),
          if (isActive)
            Container(
              margin: const EdgeInsets.only(top: 4),
              height: 2,
              width: 12,
              decoration: BoxDecoration(
                color: const Color(0xff54408C),
                borderRadius: BorderRadius.circular(10),
              ),
            )
        ],
      ),
    );
  }
}


class _BookItem extends StatelessWidget {
  final String title;
  final String price;
  final String image;
  const _BookItem({required this.title, required this.price, required this.image});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              image,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          price,
          style: const TextStyle(
            color: Color(0xff54408C),
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}