import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController(initialPage: 0);

  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (int page) {
                setState(() {
                  _currentPage = page;
                });
              },
              children: [
                buildOnboardingPage(
                  context,
                  'assets/images/unbording1.png', // Replace with actual image paths
                  Colors.green.shade300,
                  'Quality',
                  'Sell your farm fresh products directly to \nconsumers, cutting out the middleman and\n reducing emissions of the global supply chain.',
                  Colors.green,
                ),
                buildOnboardingPage(
                  context,
                  'assets/images/unboding2.png', // Replace with actual image paths
                  Colors.orange.shade300,
                  'Convenient',
                  'Our team of delivery drivers will make sure\n your orders are picked up on time and \npromptly delivered to your customers.',
                  Colors.orange,
                ),
                buildOnboardingPage(
                  context,
                  'assets/images/unboding3.png', // Replace with actual image paths
                  Colors.amber.shade300,
                  'Local',
                  'We love the earth and know you do too! Join us \nin reducing our local carbon footprint one order\n at a time.',
                  Colors.amber,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  // Method to create a single onboarding page
  Widget buildOnboardingPage(BuildContext context, String imagePath, Color bgColor,
      String title, String description, Color buttonColor) {
    var screenHeight = MediaQuery.of(context).size.height;
    return Container(
      color: bgColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Image at the top
          Expanded(
            flex: 2,
            child: Image.asset(
              imagePath,
              // fit: BoxFit.cover,
            ),
          ),

          // Centered container with text and buttons
          Expanded(
            flex: 2,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 1, vertical: 0),
              decoration: BoxDecoration(
                color: Colors.white, // White background for the text container
                borderRadius: BorderRadius.only(topLeft: Radius.circular(40),topRight: Radius.circular(40)), // Rounded corners
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  // Title
                  SizedBox(height: screenHeight * 0.02,),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.06,),

                  // Description
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.05,),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (index) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        width: _currentPage == index ? 10 : 8,
                        height: _currentPage == index ? 10 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index ? Colors.black : Colors.grey,
                          shape: BoxShape.circle,
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: screenHeight * 0.06,),
                  ElevatedButton(
                    onPressed: () {
                      // Add your onPressed functionality here
                    },
                    style: ElevatedButton.styleFrom(

                      backgroundColor: buttonColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 45, vertical: 18),
                    ),
                    child: Text(
                      'Join the movement!',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),

                  // 'Login' text
                  TextButton(
                    onPressed: () {
                      // Add your onPressed functionality for Login here
                    },
                    child: Text(
                      'Login',
                      style: TextStyle(
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
