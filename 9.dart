import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DigitalIDCard(),
    );
  }
}

class DigitalIDCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Digital ID Card"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: Card(
          elevation: 10,
          margin: EdgeInsets.all(20),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          child: Padding(
            padding: const EdgeInsets.all(20.0),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                // Profile Image
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/profile.jpg'),
                ),

                SizedBox(height: 15),

                // Name
                Text(
                  "Ankita Prachi",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 5),

                // Department
                Text(
                  "Department of CSE",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[700],
                  ),
                ),

                SizedBox(height: 15),

                Divider(
                  thickness: 2,
                ),

                // ID Number
                ListTile(
                  leading: Icon(Icons.badge, color: Colors.blue),
                  title: Text("ID: 106_FA_9"),
                ),

                // Email
                ListTile(
                  leading: Icon(Icons.email, color: Colors.red),
                  title: Text("ankita@gmail.com"),
                ),

                // Phone Number
                ListTile(
                  leading: Icon(Icons.phone, color: Colors.green),
                  title: Text("+8801XXXXXXXXX"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}