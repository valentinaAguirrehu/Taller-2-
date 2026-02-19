import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Product {
  final String name;
  final String description;
  final double price;
  final String image;

  const Product({
    required this.name,
    required this.description,
    required this.price,
    required this.image,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static final List<Product> products = [
    Product(
      name: "Laptop",
      description: "High performance laptop.",
      price: 1200,
      image: "https://picsum.photos/300/200?random=1",
    ),
    Product(
      name: "Headphones",
      description: "Wireless headphones.",
      price: 300,
      image: "https://picsum.photos/300/200?random=2",
    ),
    Product(
      name: "Smartphone",
      description: "Latest smartphone device.",
      price: 900,
      image: "https://picsum.photos/300/200?random=3",
    ),
  ];

  static final List<Product> cart = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const ProductListScreen(),
    );
  }
}

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  void addToCart(Product product) {
    setState(() {
      MyApp.cart.add(product);
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("${product.name} added to cart")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("E-Commerce"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: MyApp.products.length,
        itemBuilder: (context, index) {
          final product = MyApp.products[index];

          return Card(
            color: Colors.grey[900],
            margin: const EdgeInsets.all(12),
            child: ListTile(
              leading: Image.network(
                product.image,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(
                product.name,
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                "\$${product.price}",
                style: const TextStyle(color: Colors.white70),
              ),
              trailing: ElevatedButton(
                onPressed: () => addToCart(product),
                child: const Text("Add"),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(product: product),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final Product product;

  const DetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black, title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(product.image),
            const SizedBox(height: 20),
            Text(
              product.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product.description,
              style: const TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 10),
            Text(
              "\$${product.price}",
              style: const TextStyle(fontSize: 20, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double total = 0;
    for (var item in MyApp.cart) {
      total += item.price;
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Shopping Cart"),
      ),
      body: MyApp.cart.isEmpty
          ? const Center(
              child: Text(
                "Cart is empty",
                style: TextStyle(color: Colors.white),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: MyApp.cart.length,
                    itemBuilder: (context, index) {
                      final product = MyApp.cart[index];
                      return ListTile(
                        title: Text(
                          product.name,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          "\$${product.price}",
                          style: const TextStyle(color: Colors.white70),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    "Total: \$${total.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ],
            ),
    );
  }
}
