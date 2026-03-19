import 'package:finalproject/CartPage.dart';
import 'package:finalproject/CategoryPage.dart';
import 'package:finalproject/home.dart';
import 'package:finalproject/signIn.dart';
import 'package:flutter/material.dart';

class Profilepage extends StatefulWidget {
  const Profilepage({super.key});

  @override
  State<Profilepage> createState() => _Profilepage();
}

class _Profilepage extends State<Profilepage> {
  int _currentIndex = 3; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            "Profile",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            height: 80,
            width: .infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 0.5),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage("assets/images/profile.png"),
              ),
              title: const Text(
                "John Doe",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              subtitle: const Text(
                "(+1) 234 567 890",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              trailing: TextButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => signIn(),));

              }, child: const Text(
                "Logout",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),)
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20,top: 20),
            child: Row(
              children: [
                Icon(Icons.person,color: Colors.deepPurple,),
                SizedBox(width: 12,),
                Text("My Account ",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: .bold),),
                 Spacer(),
                Icon(Icons.arrow_forward_ios_outlined,),

              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20,top: 20),
            child: Row(
              children: [
                Icon(Icons.location_on,color:Colors.deepPurple ,),
                SizedBox(width: 12,),
                Text("Address",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: .bold),),
                Spacer(),
                Icon(Icons.arrow_forward_ios_outlined,),

              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 20,top: 20),
            child: Row(
              children: [
                Icon(Icons.local_offer_sharp,color:Colors.deepPurple ,),
                SizedBox(width: 12,),
                Text("Offers & Promos",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: .bold),),
                Spacer(),
                Icon(Icons.arrow_forward_ios_outlined,),

              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 20,top: 20),
            child: Row(
              children: [
                Icon(Icons.favorite,color:Colors.deepPurple ,),
                SizedBox(width: 12,),
                Text("Your Favourite",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: .bold),),
                Spacer(),
                Icon(Icons.arrow_forward_ios_outlined,),

              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 20,top: 20),
            child: Row(
              children: [
                Icon(Icons.list,color:Colors.deepPurple ,),
                SizedBox(width: 12,),
                Text("Order History",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: .bold),),
                Spacer(),
                Icon(Icons.arrow_forward_ios_outlined,),

              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 20,top: 20),
            child: Row(
              children: [
                Icon(Icons.comment,color:Colors.deepPurple ,),
                SizedBox(width: 12,),
                Text("Help Center",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: .bold),),
                Spacer(),
                Icon(Icons.arrow_forward_ios_outlined,),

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
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const home()),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => Categorypage()),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => Cartpage()),
            );
          }
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "Category"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}