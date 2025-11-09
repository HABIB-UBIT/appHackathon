import 'package:flutter/material.dart';
import 'package:project/Screens/productdetail.dart';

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
        // automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text('Home Screen'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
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
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  suffixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 177,
                child: ListView(
                  shrinkWrap: true,
                  // physics: NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 350,
                          margin: EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/lady.jpg'),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        Positioned(
                          // bottom: 50,
                          // left: 50,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 45,
                                  vertical: 80,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(90),
                                    bottomRight: Radius.circular(90),
                                  ),
                                ),
                                child: Text(
                                  'Up to 30% Off',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Stack(
                      children: [
                        Container(
                          width: 350,
                          margin: EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/lady.jpg'),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        Positioned(
                          // bottom: 50,
                          // left: 50,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 45,
                                  vertical: 80,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(90),
                                    bottomRight: Radius.circular(90),
                                  ),
                                ),
                                child: Text(
                                  '8th Nov to 20th Nov',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Categories',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      // Handle See All press
                    },
                    child: Text('See All'),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 90, // enough to fit image + text
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Column(
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE4F3EA),
                            borderRadius: BorderRadius.circular(8),
                            image: const DecorationImage(
                              image: AssetImage('assets/Vegetable.png'),
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text('Vegetables'),
                      ],
                    ),
                    const SizedBox(width: 20),
                    Column(
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFECE8),
                            borderRadius: BorderRadius.circular(8),
                            image: const DecorationImage(
                              image: AssetImage('assets/Fruits.png'),
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text('Gifts'),
                      ],
                    ),
                    const SizedBox(width: 20),
                    Column(
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF6E4),
                            borderRadius: BorderRadius.circular(8),
                            image: const DecorationImage(
                              image: AssetImage('assets/Eggs.png'),
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text('Fashion'),
                      ],
                    ),
                    const SizedBox(width: 20),
                    Column(
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1EDFC),
                            borderRadius: BorderRadius.circular(8),
                            image: const DecorationImage(
                              image: AssetImage('assets/Meat.png'),
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text('Gadgets'),
                      ],
                    ),
                    const SizedBox(width: 20),
                    Column(
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE4F3EA),
                            borderRadius: BorderRadius.circular(8),
                            image: const DecorationImage(
                              image: AssetImage('assets/Meat1.png'),
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text('Computers'),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Featured Products',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      // Handle See All press
                    },
                    child: Text('See All'),
                  ),
                ],
              ),

              // Featured Products
              SizedBox(height: 10),
              SizedBox(
                height: 220,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(
                        12,
                      ), // match container's border radius
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Productdetail(), // your detail page
                          ),
                        );
                      },
                      child: Container(
                        width: 150,
                        decoration: BoxDecoration(
                          color: Colors.white, // background color for the card
                          borderRadius: BorderRadius.circular(
                            12,
                          ), // round the corners
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromRGBO(
                                0,
                                0,
                                0,
                                0.1,
                              ), // mild shadow
                              spreadRadius: 2,
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              height: 150,
                              width: 150,
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage('assets/handsfree.png'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'TMA-2 HD Wireless',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const Text(
                              'Rp. 1.500.000',
                              style: TextStyle(color: Color(0xFFFE3A30)),
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                Icon(Icons.star, color: Colors.amber, size: 16),
                                Text('4.6'),
                                SizedBox(width: 15),
                                Text('86 Reviews'),
                                SizedBox(width: 15),
                                Icon(Icons.more_vert_outlined, size: 16),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ), // optional padding at the bottom
                          ],
                        ),
                      ),
                    ),

                    SizedBox(width: 10),
                    Container(
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.white, // background color for the card
                        borderRadius: BorderRadius.circular(
                          12,
                        ), // round the corners
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromRGBO(
                              0,
                              0,
                              0,
                              0.1,
                            ), // mild shadow
                            spreadRadius: 2,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/headphones.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'TMA-2 HD Wireless',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const Text(
                            'Rp. 1.500.000',
                            style: TextStyle(color: Color(0xFFFE3A30)),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Text('4.6'),
                              SizedBox(width: 15),
                              Text('86 Reviews'),
                              SizedBox(width: 15),
                              Icon(Icons.more_vert_outlined, size: 16),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ), // optional padding at the bottom
                        ],
                      ),
                    ),

                    SizedBox(width: 10),
                    Container(
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.white, // background color for the card
                        borderRadius: BorderRadius.circular(
                          12,
                        ), // round the corners
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromRGBO(
                              0,
                              0,
                              0,
                              0.1,
                            ), // mild shadow
                            spreadRadius: 2,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/handsfree.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'TMA-2 HD Wireless',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const Text(
                            'Rp. 1.500.000',
                            style: TextStyle(color: Color(0xFFFE3A30)),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Text('4.6'),
                              SizedBox(width: 15),
                              Text('86 Reviews'),
                              SizedBox(width: 15),
                              Icon(Icons.more_vert_outlined, size: 16),
                            ],
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Container(
                  height: 150,
                  width: 350,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0ACF83), // background color
                    borderRadius: BorderRadius.circular(20), // rounded corners
                  ),
                  padding: const EdgeInsets.all(
                    16,
                  ), // optional padding inside container
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .spaceBetween, // space between text & image
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Text on the left
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'C02 - Cable Multifuntion',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Shop Now',
                            style: TextStyle(color: Colors.white, fontSize: 19),
                          ),
                        ],
                      ),
                      // Image on the right
                      Container(
                        height: 80,
                        width: 80,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/handsfree.png'),
                            // fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Best Sellers',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      // Handle See All press
                    },
                    child: Text('See All'),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 220,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Container(
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.white, // background color for the card
                        borderRadius: BorderRadius.circular(
                          12,
                        ), // round the corners
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromRGBO(
                              0,
                              0,
                              0,
                              0.1,
                            ), // mild shadow
                            spreadRadius: 2,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/handsfree.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'TMA-2 HD Wireless',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const Text(
                            'Rp. 1.500.000',
                            style: TextStyle(color: Color(0xFFFE3A30)),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Text('4.6'),
                              SizedBox(width: 15),
                              Text('86 Reviews'),
                              SizedBox(width: 15),
                              Icon(Icons.more_vert_outlined, size: 16),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ), // optional padding at the bottom
                        ],
                      ),
                    ),

                    SizedBox(width: 10),
                    Container(
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.white, // background color for the card
                        borderRadius: BorderRadius.circular(
                          12,
                        ), // round the corners
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromRGBO(
                              0,
                              0,
                              0,
                              0.1,
                            ), // mild shadow
                            spreadRadius: 2,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/headphones.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'TMA-2 HD Wireless',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const Text(
                            'Rp. 1.500.000',
                            style: TextStyle(color: Color(0xFFFE3A30)),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Text('4.6'),
                              SizedBox(width: 15),
                              Text('86 Reviews'),
                              SizedBox(width: 15),
                              Icon(Icons.more_vert_outlined, size: 16),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ), // optional padding at the bottom
                        ],
                      ),
                    ),

                    SizedBox(width: 10),
                    Container(
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.white, // background color for the card
                        borderRadius: BorderRadius.circular(
                          12,
                        ), // round the corners
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromRGBO(
                              0,
                              0,
                              0,
                              0.1,
                            ), // mild shadow
                            spreadRadius: 2,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/handsfree.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'TMA-2 HD Wireless',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const Text(
                            'Rp. 1.500.000',
                            style: TextStyle(color: Color(0xFFFE3A30)),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Text('4.6'),
                              SizedBox(width: 15),
                              Text('86 Reviews'),
                              SizedBox(width: 15),
                              Icon(Icons.more_vert_outlined, size: 16),
                            ],
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Container(
                  height: 150,
                  width: 350,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3669C9), // background color
                    borderRadius: BorderRadius.circular(20), // rounded corners
                  ),
                  padding: const EdgeInsets.all(
                    16,
                  ), // optional padding inside container
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .spaceBetween, // space between text & image
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Text on the left
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Modular Headphone',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Shop Now',
                            style: TextStyle(color: Colors.white, fontSize: 19),
                          ),
                        ],
                      ),
                      // Image on the right
                      Container(
                        height: 80,
                        width: 80,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/headphones.png'),
                            // fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
