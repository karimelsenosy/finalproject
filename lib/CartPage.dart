import 'package:finalproject/CategoryPage.dart';
import 'package:finalproject/ProfilePage.dart';
import 'package:finalproject/home.dart';
import 'package:flutter/material.dart';

class CartItemModel {
  String title;
  double price;
  String image;
  int count;

  CartItemModel({
    required this.title,
    required this.price,
    required this.image,
    required this.count,
  });
}

class Cartpage extends StatefulWidget {
  const Cartpage({super.key});

  @override
  State<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
  int _currentIndex = 2;

  // 1. Create the data list
  List<CartItemModel> myCart = [
    CartItemModel(title: "Regular Fit Slogan", price: 20.99, image: "assets/images/bright.png", count: 2),
    CartItemModel(title: "where are you", price: 27.12, image: "assets/images/wh.png", count: 1),
  ];

  // 2. Calculation Logic
  double get subTotal => myCart.fold(0, (sum, item) => sum + (item.price * item.count));
  double get shippingFee => 30.0;
  double get total => subTotal + shippingFee;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("My Cart", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: myCart.length,
                itemBuilder: (context, index) {
                  final item = myCart[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 15),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade200),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Image.asset(item.image, width: 80, height: 80, fit: BoxFit.cover),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              const SizedBox(height: 15),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("\$ ${item.price}", style: const TextStyle(fontWeight: FontWeight.bold)),
                                  Row(
                                    children: [
                                      // MINUS BUTTON
                                      _qtyBtn(Icons.remove, () {
                                        if (item.count > 1) {
                                          setState(() => item.count--);
                                        }
                                      }),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 10),
                                        child: Text("${item.count}", style: const TextStyle(fontWeight: FontWeight.bold)),
                                      ),
                                      // PLUS BUTTON
                                      _qtyBtn(Icons.add, () {
                                        setState(() => item.count++);
                                      }, isAdd: true),
                                    ],
                                  ),
                                ],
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

            /// Totals Section
            const Divider(),
            _priceRow("Sub-total", "\$ ${subTotal.toStringAsFixed(2)}"),
            _priceRow("VAT (%)", "\$ 0.00"),
            _priceRow("Shipping fee", "\$ ${shippingFee.toStringAsFixed(2)}"),

            const Divider(),
            _priceRow("Total", "\$ ${total.toStringAsFixed(2)}", isTotal: true),


            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff1F1F1F),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Go To Checkout", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == _currentIndex) return;
          if (index == 0) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const home()));
          if (index == 1) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Categorypage()));
          if (index == 3) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Profilepage()));
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "Category"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }

  Widget _priceRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: isTotal ? 18 : 16, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(fontSize: isTotal ? 18 : 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _qtyBtn(IconData icon, VoidCallback action, {bool isAdd = false}) {
    return GestureDetector(
      onTap: action,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 16, color: isAdd ? Colors.black : Colors.grey),
      ),
    );
  }
}