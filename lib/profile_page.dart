import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profile Page',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      body: ListView(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: 150,
                    color: Colors.blueGrey.shade300,
                  ),
                  Positioned(
                    bottom: 10,
                    left: 20,
                    child: CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage("assets/profile1.jpg"),
                    ),
                  ),
                  Positioned(
                    bottom: 15,
                    right: 20,
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.edit, color: Colors.white),
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(9.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Mohamed Hafez",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.email),
                        SizedBox(width: 10),
                        Text(
                          "mohamedafia@gmail.com",
                          style: TextStyle(fontSize: 15),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.phone),
                        SizedBox(width: 10),
                        Text("+201019371562", style: TextStyle(fontSize: 12)),
                      ],
                    ),

                    buidListCard(
                      "Task 1",
                      "Complete your Profile",
                      Icons.file_copy_sharp,

                      Icons.check_circle_rounded,
                      Colors.green,
                    ),
                    SizedBox(height: 10),
                    buidListCard(
                      "Task 2",
                      "Verify Your email",
                      Icons.file_copy_sharp,
                      Icons.hourglass_bottom,
                      const Color.fromARGB(255, 245, 167, 33),
                    ),
                    SizedBox(height: 10),
                    buidListCard(
                      "Task 3",
                      "Add your phone number",
                      Icons.file_copy_sharp,
                      Icons.cancel_outlined,
                      Colors.red,
                    ),
                    SizedBox(height: 10),
                    Card(
                      child: Card(
                        color: Colors.grey.shade200,
                        shadowColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 4,
                        child: Padding(
                          padding: EdgeInsets.all(10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Icon(Icons.settings, color: Colors.black),
                              SizedBox(width: 10),
                              Text(
                                "Settings",
                                style: TextStyle(color: Colors.black),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),

                    bildCard(),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget buidListCard(
  String titl, [
  String? subtitle,
  IconData? icon,
  IconData? icon2,

  Color? icon2Color,
]) {
  return Card(
    shadowColor: Colors.black,
    elevation: 4,
    child: ListTile(
      tileColor: Colors.grey.shade200,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      leading: Icon(icon, color: Colors.black),
      title: Text(titl),
      subtitle: Text(subtitle ?? ''),
      trailing: Icon(icon2, color: icon2Color ?? Colors.black),
    ),
  );
}

Widget bildCard() {
  return SizedBox(
    width: double.infinity,
    child: Card(
      color: Colors.blueAccent.shade200,

      shadowColor: Colors.redAccent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 5,
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Premium Member ", style: TextStyle(color: Colors.white)),
            Icon(Icons.star, color: Colors.orange),
          ],
        ),
      ),
    ),
  );
}
