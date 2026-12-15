
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover photo with profile picture
            Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset(
                  'assets/images/cover.jpg',
                  width: double.infinity,
                  height: 190,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  bottom: -45,
                  left: 20,
                  child: CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage(
                        'assets/images/profile.jpg',
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 55),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Carla Marie Kuan',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            
            const Padding(
  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  child: Text(
    'BS Information Technology',
    style: TextStyle(color: Colors.grey),
  ),
),

const Padding(
  padding: EdgeInsets.symmetric(horizontal: 16),
  child: Row(
    children: [
      Expanded(
        child: SizedBox(
          height: 40,
          child: ElevatedButton(
            onPressed: null,
            child: Text('Edit Profile'),
          ),
        ),
      ),
      SizedBox(width: 10),
      Icon(Icons.more_horiz, size: 30),
    ],
  ),
),
            const Divider(),

            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Friends',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.people, size: 35, color: Colors.blue),
                Icon(Icons.person, size: 35, color: Colors.blue),
                Icon(Icons.group, size: 35, color: Colors.blue),
              ],
            ),

            const Divider(),

            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Posts',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue,
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: Text(
                'Carla Marie Kuan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Just now'),
            ),

            Image.asset(
              'assets/images/profile.jpg',
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),

            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Welcome to my profile!'),
            ),
          ],
        ),
      ),
    );
  }
}
