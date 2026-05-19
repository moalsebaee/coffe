import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EA),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Coffee Menu",
          style: TextStyle(color: Color(0xFF3E2723)),
        ),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          CoffeeCard(
            name: "Cappuccino",
            desc: "Rich espresso with creamy foam",
            price: "\$4.5",
            image: "assets/coffe.png",
          ),
          CoffeeCard(
            name: "Latte",
            desc: "Smooth milk coffee",
            price: "\$5.0",
            image: "assets/iced.png",
          ),
          CoffeeCard(
            name: "Iced Coffee",
            desc: "Cold & refreshing",
            price: "\$6.0",
            image: "assets/pic3.png",
          ),
        ],
      ),
    );
  }
}

class CoffeeCard extends StatelessWidget {
  final String name;
  final String desc;
  final String price;
  final String image;

  const CoffeeCard({
    super.key,
    required this.name,
    required this.desc,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            color: Colors.black.withOpacity(0.08),
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
            child: Image.asset(
              image,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),
                Text(desc, style: const TextStyle(color: Colors.grey)),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    FloatingActionButton.small(
                      backgroundColor: const Color(0xFF6D4C41),
                      child: const Icon(Icons.add, color: Colors.white),
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/details',
                          arguments: {
                            'image': image,
                            'name': name,
                            'desc': desc,
                            'price': price,
                          },
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
