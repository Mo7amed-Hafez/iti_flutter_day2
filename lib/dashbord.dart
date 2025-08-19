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
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildStatCard("120", "Users", Colors.red),
                buildStatCard("55", "Sales", Colors.green),
                buildStatCard("30", "Orders", Colors.blue),
              ],
            ),

            const SizedBox(height: 20),

            Card(
              shadowColor: Colors.black,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: SizedBox(
                height: 90,
                child: ListTile(
                  title: const Text(
                    "Monthly Report",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: const Icon(Icons.bar_chart, color: Colors.grey),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Recent Users",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            buildUserTile("Ali", "ali@email.com"),
            buildUserTile("Boda", "boda@email.com"),
            buildUserTile("Mohamed", "Mohamed@email.com"),

            const SizedBox(height: 20),

            const Text(
              "Recent Orders",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            buildOrderTile("#1001", "Shipped"),
            buildOrderTile("#1002", "Pending"),
            buildOrderTile("#1003", "Delivered"),
          ],
        ),
      ),
    );
  }
}

/// function to build Cards (Users / Sales / Orders)
Widget buildStatCard(String number, String label, Color color) {
  return Expanded(
    child: Card(
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        child: Column(
          children: [
            Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    ),
  );
}

/// function to build Users
Widget buildUserTile(String name, String email) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.purple.shade100,
        child: Text(name[0]),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(email),
    ),
  );
}

/// function to build Orders
Widget buildOrderTile(String orderId, String status) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    child: ListTile(
      leading: const Icon(Icons.shopping_cart),
      title: Text(orderId),
      trailing: Text(
        status,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  );
}
