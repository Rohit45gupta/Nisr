import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Grocery Plus"),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.0),
            child: Icon(Icons.notifications_none),
          )
        ],
      ),
      body: ListView(
        children: [
          Column(
            children: [
              // Your location section
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.green,
                      child: Center(
                        child: Icon(Icons.location_on_outlined, color: Colors.white),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Your Location"),
                        Text(
                          "32 Llanberis Close,Tonteg,CF38 1HR",
                          style: TextStyle(fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 33.0),
                    child: Icon(Icons.arrow_forward_ios, color: Colors.black),
                  ),
                ],
              ),
              SizedBox(height: 15),
              // Search bar section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.search),
                    hintText: "Search Anything",
                  ),
                ),
              ),

              // Vertical GridView for products
              SizedBox(height: 15),
              // Horizontal scrolling GridView
              SizedBox(
                height: 650, // Set height for the grid
                child: GridView.builder(
                  scrollDirection: Axis.vertical, // Vertical scrolling
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // Two products per row
                    crossAxisSpacing: 10, // Spacing between items horizontally
                    mainAxisSpacing: 10, // Spacing between items vertically
                  ),
                  itemCount: 6, // Set the number of products you want to display
                  itemBuilder: (context, index) {
                    return ProductCard(
                      image: "assets/images/capsule_image.png",
                      label: "Product ${index + 1}",
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      )
    );
  }
}

// Custom ProductCard widget
class ProductCard extends StatelessWidget {
  final String image;
  final String label;

  const ProductCard({Key? key, required this.image, required this.label}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // Align vertically centered
        children: [
          // Product image container
          Container(
            width: double.infinity,  // Set width for the image container
            height: 180, // Set height for the container to fit the image
            padding: const EdgeInsets.all(10), // Padding for spacing inside the container
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white, // Set background color for the container
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(0, 3), // Shadow position
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Product image
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 10), // Space between image and text
                // Product label
                Text(
                  label,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  textAlign: TextAlign.center, // Center the text below the image
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
