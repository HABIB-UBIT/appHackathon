import 'package:flutter/material.dart';
import 'package:project/Screens/addtocart.dart';
// import 'package:project/auth/login.dart';
// import 'package:project/auth/verificationCode.dart';
// import 'package:project/widget/button.dart';

class Productdetail extends StatefulWidget {
  const Productdetail({super.key});

  @override
  State<Productdetail> createState() => _ProductdetailState();
}

class _ProductdetailState extends State<Productdetail> {
  @override
  Widget build(BuildContext context) {
    final reviews = [
      {
        "name": "Yelena Belova",
        "time": "2 Minggu yang lalu",
        "rating": 4,
        "review":
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
        "image": "assets/user1.jpg",
      },
      {
        "name": "Stephen Strange",
        "time": "1 Bulan yang lalu",
        "rating": 4,
        "review":
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
        "image": "assets/user2.jpg",
      },
      {
        "name": "Peter Parker",
        "time": "2 Bulan yang lalu",
        "rating": 4,
        "review":
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
        "image": "assets/user3.jpg",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Product Detail'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_sharp),
            onPressed: () {
              // Handle notification icon press
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              // Handle search icon press
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.35,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/headphones.png'),
                  // fit: BoxFit.cover,
                ),
              ),
            ),

            // Product Name & Price
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'TMA-2 HD Wireless',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Rp. 1.500.000',
                    style: TextStyle(fontSize: 18, color: Color(0xFFFE3A30)),
                  ),
                  const SizedBox(height: 5),
                  // Rating & Reviews & Availability
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      SizedBox(width: 4),
                      Text('4.6'),
                      SizedBox(width: 15),
                      Text('86 Reviews'),
                      SizedBox(width: 15),
                      Text(
                        'Tersedia: 250',
                        style: TextStyle(color: Colors.green),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),

            // Store Info
            ListTile(
              leading: const CircleAvatar(
                backgroundImage: AssetImage(
                  'assets/business.png',
                ), // store logo
              ),
              title: const Text('Shop Larson Electronic'),
              subtitle: const Text('Official Store'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),

            const SizedBox(height: 15),

            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Description Product',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'The speaker unit contains a diaphragm that is precision-grown from NAC Audio bio-cellulose, making it stiffer, lighter and stronger than regular PET speaker units, and allowing the sound-producing diaphragm to vibrate without the levels of distortion found in other speakers.\n\n'
                    'The speaker unit contains a diaphragm that is precision-grown from NAC Audio bio-cellulose, making it stiffer, lighter and stronger than regular PET speaker units, and allowing the sound-producing diaphragm to vibrate without the levels of distortion found in other speakers.',
                    style: TextStyle(fontSize: 14, color: Colors.black),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Categories Header
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       const Text(
            //         'Categories',
            //         style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            //       ),
            //       TextButton(
            //         onPressed: () {
            //           // Handle See All press
            //         },
            //         child: const Text('See All'),
            //       ),
            //     ],
            //   ),
            // ),
            const SizedBox(height: 10),

            // Reviews Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Reviews',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: reviews.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final review = reviews[index];
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage(
                              review["image"] as String,
                            ),
                            radius: 25,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      review["name"] as String,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      review["time"] as String,
                                      style: const TextStyle(
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                // Row(
                                //   children: List.generate(5, (i) {
                                //     // if (i < review["rating"] as int) {
                                //       return const Icon(Icons.star,
                                //           color: Colors.amber, size: 16);
                                //     } else {
                                //       return const Icon(Icons.star_border,
                                //           color: Colors.grey, size: 16);
                                //     }
                                //   }),
                                // ),
                                const SizedBox(height: 4),
                                Text(
                                  review["review"] as String,
                                  style: const TextStyle(color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        // Handle See All Reviews
                      },
                      child: const Text("See All Reviews"),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // Handle "Added" button click
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.blue, // Example: grey for "Added"
                      ),
                      child: const Text("Added"),
                    ),
                  ),
                  const SizedBox(width: 16), // spacing between buttons
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => AddToCartPage()));
                        // Handle "Add to Cart" button clic
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.red, // Example: red for "Add to Cart"
                      ),
                      child: const Text("Add to Cart"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
