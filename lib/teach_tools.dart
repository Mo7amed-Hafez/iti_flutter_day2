import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TechToolsPage(),
    );
  }
}

class TechToolsPage extends StatelessWidget {
  TechToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Tech Tools",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFFF8F0FF),
        elevation: 0,
      ),
      body: ListView(
        padding: EdgeInsets.all(12),
        children: [
          buildCard(
            title: "Flutter",
            subtitle: "Cross-platform framework",
            desc: "Build beautiful native apps in record time.",
            image: AssetImage("assets/fl.png"),
          ),
          buildCard(
            title: "Dart",
            subtitle: "Programming Language",
            desc: "Optimized for UI, developed by Google.",
            image: AssetImage("assets/dart.jpg"),
          ),
          buildCard(
            title: "Firebase",
            subtitle: "Backend as a Service",
            desc: "Realtime database, auth, and more.",
            image: AssetImage("assets/fire.png"),
          ),
          buildCard(
            title: "GitHub",
            subtitle: "Code Hosting",
            desc: "Host and review code, manage projects.",
            image: AssetImage("assets/hub.png"),
          ),
          buildCard(
            title: "VS Code",
            subtitle: "Code Editor",
            desc: "Free, open source code editor by Microsoft.",
            image: AssetImage("assets/vs.jpg"),
          ),
          buildCard(
            title: "Android",
            subtitle: "Mobile OS",
            desc: "Most popular mobile operating system.",
            image: AssetImage("assets/and.png"),
          ),
        ],
      ),
    );
  }
}

Widget buildCard({
  required String title,
  required String subtitle,
  required String desc,
  required ImageProvider image,
}) {
  return Card(
    color: Color.fromARGB(212, 255, 249, 249),
    elevation: 4,
    shadowColor: Colors.black,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    margin: EdgeInsets.symmetric(vertical: 8),
    child: ListTile(
      minVerticalPadding: .2,
      contentPadding: EdgeInsets.all(12),
      leading: CircleAvatar(
        backgroundImage: image,
        radius: 25,
        backgroundColor: Colors.transparent,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: Colors.black,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.deepPurple,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 4),
          Text(desc, style: TextStyle(color: Colors.black87, fontSize: 14)),
        ],
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: Colors.deepPurple,
        size: 20,
      ),
    ),
  );
}
