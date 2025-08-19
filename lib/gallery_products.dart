import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProductsGallery(),
    );
  }
}

class ProductsGallery extends StatelessWidget {
  const ProductsGallery({super.key});

  // علشان نخذ بيانات المنتجات
  final List<Map<String, String>> products = const [
    {
      "title": "Network 1",
      "subtitle": "A Ferrari network image",
      "image":
          "https://cdn.motor1.com/images/mgl/qkk7zv/s3/novitec-ferrari-sf90-stradale-2022.webp",
    },
    {
      "title": "Asset 1",
      "subtitle": "Porsche 911 GT3 RS",
      "image": "assets/GT3.jpg",
    },
    {
      "title": "Network 2",
      "subtitle": "Bugatti Tourbillon",
      "image":
          "https://hips.hearstapps.com/hmg-prod/images/2026-bugatti-tourbillon-104-66709d54aa287.jpg?crop=0.819xw:0.692xh;0.0994xw,0.185xh&resize=1200:*",
    },
    {
      "title": "Asset 2",
      "subtitle": "Mercedes cls 63 AMG",
      "image": "assets/cls.jpg",
    },
    {
      "title": "Network 3",
      "subtitle": "Yet another image",
      "image":
          "https://cdn.motor1.com/images/mgl/qkk7zv/s3/novitec-ferrari-sf90-stradale-2022.webp",
    },
    {
      "title": "Network 4",
      "subtitle": "Mercedes Maybach GLS",
      "image":
          "https://stimg.cardekho.com/images/carexteriorimages/630x420/Mercedes-Benz/Maybach-GLS/8443/1715664574127/front-left-side-47.jpg?tr=w-664",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products Gallery"),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.grid_view)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.list)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // عمودين
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 3 / 4, // التحكم في نسبة الطول للعرض
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return buildProductCard(
              product["title"]!,
              product["subtitle"]!,
              product["image"]!,
            );
          },
        ),
      ),
    );
  }
}

// علشان نبني كارد للمنتج
Widget buildProductCard(String title, String subtitle, String imagePath) {
  final bool isNetwork =
      imagePath.startsWith("http") || imagePath.startsWith("https");

  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    child: Stack(
      children: [
        // الصورة
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: isNetwork
              ? Image.network(
                  imagePath,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                )
              : Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
        ),

        Positioned(
          top: 8,
          right: 8,
          child: CircleAvatar(
            backgroundColor: Colors.white70,
            child: IconButton(
              icon: const Icon(Icons.zoom_in, color: Colors.purple),
              onPressed: () {},
            ),
          ),
        ),

        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.7),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(15),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
