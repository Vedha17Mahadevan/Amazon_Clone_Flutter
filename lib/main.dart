import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AmazonHomePage(),
    );
  }
}

class AmazonHomePage extends StatelessWidget {
  const AmazonHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // ---------------- APP BAR ----------------
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E4A7D),
        title: const Text(
          "amazon",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.shopping_cart),
          )
        ],
      ),

      // ---------------- BODY ----------------
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              TextField(
                decoration: InputDecoration(
                  hintText: "Search Product",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Popular Section
              const Text(
                "Popular",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 230,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    ProductCard(
                      name: "Smart Watch",
                      price: "\$250",
                      imageUrl:
                          "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9",
                    ),
                    ProductCard(
                      name: "Apple AirPods Pro",
                      price: "\$275",
                      imageUrl:
                          "https://images.unsplash.com/photo-1505740420928-5e560c06d30e",
                    ),
                    ProductCard(
                      name: "JBL Speaker",
                      price: "\$250",
                      imageUrl:
                          "https://images.unsplash.com/photo-1518441902117-f1a2e5b3e4e3",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Promotions Section
              const Text(
                "Promotions",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 0.75,
                children: const [
                  PromoCard(
                    name: "Beats Solo",
                    price: "\$250",
                    imageUrl:
                        "https://images.unsplash.com/photo-1585386959984-a41552231693",
                  ),
                  PromoCard(
                    name: "Power Bank",
                    price: "\$250",
                    imageUrl:
                        "https://images.unsplash.com/photo-1610394211320-0f6a9b9b1f38",
                  ),
                  PromoCard(
                    name: "Flash Drive",
                    price: "\$250",
                    imageUrl:
                        "https://images.unsplash.com/photo-1600185365483-26d7a4cc7519",
                  ),
                  PromoCard(
                    name: "RAM",
                    price: "\$250",
                    imageUrl:
                        "https://images.unsplash.com/photo-1587202372775-e229f172b9d3",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      // ---------------- BOTTOM NAV ----------------
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.location_on), label: "Tracker"),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: "Message"),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications), label: "Notify"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

// ---------------- PRODUCT CARD ----------------

class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  final String imageUrl;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Expanded(
            child: Image.network(imageUrl, fit: BoxFit.contain),
          ),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(price),
          const SizedBox(height: 5),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
            ),
            onPressed: () {},
            child: const Text("Add to Cart"),
          ),
        ],
      ),
    );
  }
}

// ---------------- PROMO CARD ----------------

class PromoCard extends StatelessWidget {
  final String name;
  final String price;
  final String imageUrl;

  const PromoCard({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Expanded(
              child: Image.network(imageUrl, fit: BoxFit.contain),
            ),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(price),
            const SizedBox(height: 5),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              onPressed: () {},
              child: const Text("Add to Cart"),
            ),
          ],
        ),
      ),
    );
  }
}
