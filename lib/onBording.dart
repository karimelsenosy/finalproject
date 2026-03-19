import 'package:finalproject/signIn.dart';
import 'package:flutter/material.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home.dart'; // Ensure your home.dart file has a class named 'home' (lowercase as per your snippet)

class DataModel {
  final String imageUrl;
  final String title;
  final String description;
  DataModel({required this.imageUrl, required this.title, required this.description});
}

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<DataModel> _dataList = [
    DataModel(
      imageUrl: "assets/images/Frame1.png",
      title: "Now reading books will be easier",
      description: "Discover new worlds, join a vibrant reading community. Start your reading adventure effortlessly with us.",
    ),
    DataModel(
      imageUrl: "assets/images/Frame2.png",
      title: "Your Bookish Soulmate Awaits",
      description: "Let us be your guide to the perfect read. Discover books tailored to your tastes for a truly rewarding experience.",
    ),
    DataModel(
      imageUrl: "assets/images/Frame.png",
      title: "Start Your Adventure",
      description: "Ready to embark on a quest for inspiration and knowledge? Your adventure begins now. Let's go!",
    ),
  ];

  // Simple navigation function
  Future<void> _navigateToHome() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_seen', true);

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) =>  const signIn()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            /// Skip Button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: TextButton(
                  onPressed: _navigateToHome, // Directly calls home
                  child: const Text(
                    "Skip",
                    style: TextStyle(color: Color(0xff54408C), fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),

            /// Image Slider
            Expanded(
              flex: 3,
              child: PageView.builder(
                controller: _controller,
                itemCount: _dataList.length,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(40),
                    child: Image.asset(_dataList[index].imageUrl, fit: BoxFit.contain),
                  );
                },
              ),
            ),

            /// Content Section
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  DotsIndicator(
                    dotsCount: _dataList.length,
                    position: _currentIndex.toDouble(),
                    decorator: DotsDecorator(
                      activeColor: const Color(0xff54408C),
                      size: const Size.square(9),
                      activeSize: const Size(24, 9),
                      activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      _dataList[_currentIndex].title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xff1F1F1F)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      _dataList[_currentIndex].description,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, color: Color(0xff7A7A7A), height: 1.5),
                    ),
                  ),
                ],
              ),
            ),

            /// Action Button with IF-ELSE Logic
            Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: SizedBox(
                width: 327,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // IF ELSE LOGIC:
                    if (_currentIndex == _dataList.length - 1) {
                      // If we are on the last page, go to home
                      _navigateToHome();
                    } else {
                      // Otherwise, go to the next page
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeInOutCubic,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff54408C),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: Text(
                    _currentIndex == _dataList.length - 1 ? "Get Started" : "Continue",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
