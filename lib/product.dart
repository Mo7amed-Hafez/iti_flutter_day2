import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ProductPage());
  }
}

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product Page"), centerTitle: true),

      body: ListView(
        children: [
          buildContainer(
            title: "Porche 911 GT3 RS",
            price: "\$ 680,000",
            image: AssetImage("assets/GT3.jpg"),
            isNew: true,
          ),
          buildContainer(
            title: "Mercedes cls 63 AMG",
            price: "\$ 450,000",
            image: AssetImage("assets/cls.jpg"),
            isNew: false,
          ),
          buildContainer(
            title: "Mercedes G Class 63 AMG",
            price: "\$ 1,000,000",
            image: AssetImage("assets/g class.jpg"),
            isNew: true,
          ),
        ],
      ),
    );
  }
}

Widget buildContainer({
  required String title,
  required String price,
  required ImageProvider image,
  required bool isNew,
}) {
  return Stack(
    children: [
      Container(
        width: double.infinity,
        height: 250,
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(10),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 5,
              offset: Offset(-2, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 150,
              width: double.infinity,
              child: Image(
                image: image,
                alignment: Alignment.center,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Text(
                price,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.green,
                ),
              ),
            ),
          ],
        ),
      ),

      Positioned(
        bottom: 20,
        right: 20,
        child: ElevatedButton(onPressed: () {}, child: Text("Buy Now")),
      ),
      Positioned(
        top: 20,
        left: 20,
        child: isNew
            ? Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "New",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : Container(),
      ),
    ],
  );
}
