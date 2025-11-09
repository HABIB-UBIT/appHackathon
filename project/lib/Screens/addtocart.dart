import 'package:flutter/material.dart';
import 'package:project/Screens/checkout.dart';
import 'package:project/widget/button.dart';

class AddToCartPage extends StatefulWidget {
  const AddToCartPage({super.key});

  @override
  State<AddToCartPage> createState() => _AddToCartPageState();
}

class _AddToCartPageState extends State<AddToCartPage> {
  int quantity = 1;
  final double price = 1500000; // Example price: Rp. 1.500.000

  @override
  Widget build(BuildContext context) {
    double totalPrice = price * quantity;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Add to Cart'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.42,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/headphones.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),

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
                  Text(
                    'Rp. ${price.toStringAsFixed(0)}',
                    style: const TextStyle(
                        fontSize: 18, color: Color(0xFFFE3A30)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Quantity Selector
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Text(
                    'Quantity:',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () {
                            if (quantity > 1) {
                              setState(() {
                                quantity--;
                              });
                            }
                          },
                        ),
                        Text(
                          quantity.toString(),
                          style: const TextStyle(fontSize: 16),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            setState(() {
                              quantity++;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Total Price
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Price:',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Rp. ${totalPrice.toStringAsFixed(0)}',
                    style: const TextStyle(
                        fontSize: 16, color: Color(0xFFFE3A30)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: RoundButton(
                title: 'Checkout',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CheckoutPage()),
                  );
                },
              ),
            ),

            

            // Checkout Button
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 16),
            //   child: SizedBox(
            //     width: double.infinity,
            //     height: 50,
                
            //     // child: ElevatedButton(
            //     //   onPressed: () {
            //     //     // Handle Checkout
            //     //   },
            //     //   style: ElevatedButton.styleFrom(
            //     //     backgroundColor: Colors.red,
            //     //   ),
            //     //   child: const Text(
            //     //     'Checkout',
            //     //     style: TextStyle(fontSize: 18),
            //     //   ),
            //     // ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
