
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'facebook',
          style: TextStyle(
            color: Color(0xFF1877F2),
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.chat, color: Colors.black),
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(height: 1),

            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.home, color: Color(0xFF1877F2), size: 28),
                Icon(Icons.people_outline, size: 28),
                Icon(Icons.ondemand_video, size: 28),
                Icon(Icons.notifications_none, size: 28),
                Icon(Icons.menu, size: 28),
              ],
            ),

            const Divider(),

            ListTile(
              leading: const CircleAvatar(
                backgroundImage: AssetImage(
                  'assets/images/profile.jpg',
                ),
              ),
              title: const Text("What's on your mind?"),
            ),

            const Divider(),

            const Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                'Stories',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(
              height: 180,
              child: Row(
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Image.asset(
                            'assets/images/myday.jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Positioned(
                          bottom: 10,
                          left: 10,
                          child: Text(
                            'Your Story',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Expanded(
                    child: Center(
                      child: Icon(Icons.add_circle, size: 45),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(),

            const ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(
                  'assets/images/profile.jpg',
                ),
              ),
              title: Text(
                'Carla Marie Kuan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Just now'),
            ),

            Image.asset(
              'assets/images/cover.jpg',
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),

            const Padding(
              padding: EdgeInsets.all(12),
              child: Text('Enjoying my day!'),
            ),

            const Divider(),
          ],
        ),
      ),
    );
  }
}
