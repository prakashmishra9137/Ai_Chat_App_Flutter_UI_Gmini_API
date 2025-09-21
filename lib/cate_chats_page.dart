import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart'; // Import for widgets
import 'chat_details.dart'; // Make sure this file exists

class CateChatsPage extends StatelessWidget {
  final String categoryName;

  const CateChatsPage({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    // Dummy data for the selected category.
    // You would replace this with actual data based on 'categoryName'.
    final List<Map<String, dynamic>> categoryProfiles = [
      {
        "name": "Jenny",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 24,
        "height": "165cm",
        "bio": "hi I'm jenny sweet caring 23 y...",
      },
      {
        "name": "°Louise💜 A",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 30,
        "height": "170cm",
        "bio": "My calm, my strength, and th...",
      },
      {
        "name": "°Louise💜 A",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 30,
        "height": "170cm",
        "bio": "My calm, my strength, and th...",
      },
      {
        "name": "°Louise💜 A",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 30,
        "height": "170cm",
        "bio": "My calm, my strength, and th...",
      },
      {
        "name": "°Louise💜 A",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 30,
        "height": "170cm",
        "bio": "My calm, my strength, and th...",
      },
      {
        "name": "°Louise💜 A",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 30,
        "height": "170cm",
        "bio": "My calm, my strength, and th...",
      },
      {
        "name": "°Louise💜 A",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 30,
        "height": "170cm",
        "bio": "My calm, my strength, and th...",
      },
      {
        "name": "°Louise💜 A",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 30,
        "height": "170cm",
        "bio": "My calm, my strength, and th...",
      },
      {
        "name": "°Louise💜 A",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 30,
        "height": "170cm",
        "bio": "My calm, my strength, and th...",
      },{
        "name": "°Louise💜 A",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 30,
        "height": "170cm",
        "bio": "My calm, my strength, and th...",
      },{
        "name": "°Louise💜 A",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 30,
        "height": "170cm",
        "bio": "My calm, my strength, and th...",
      },
      {
        "name": "°Louise💜 A",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 30,
        "height": "170cm",
        "bio": "My calm, my strength, and th...",
      },




      {
        "name": "°Louise💜 A",
        "image": "images/girl.png",
        "isVerified": true,
        "isOnline": true,
        "age": 30,
        "height": "170cm",
        "bio": "My calm, my strength, and th...",
      },
      {
        "name": "Stephanie",
        "image": "images/girl.png",
        "isVerified": false,
        "isOnline": true,
        "age": 25,
        "height": "168cm",
        "bio": "I am cool and I'm fun to be w...",
      },
      {
        "name": "Bea",
        "image": "images/girl.png",
        "isVerified": false,
        "isOnline": true,
        "age": 23,
        "height": "162cm",
        "bio": "honest and loyal",
      },
      {
        "name": "Sofia",
        "image": "images/girl.png",
        "isVerified": false,
        "isOnline": true,
        "age": 26,
        "height": "175cm",
        "bio": "looking for a friend",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          categoryName,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
        elevation: 6,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        itemCount: categoryProfiles.length,
        itemBuilder: (context, index) {
          final profile = categoryProfiles[index];
          return _ProfileCard(
            profile: profile,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ChatDetailsPage(chatTitle: profile["name"])),
              );
            },
          );
        },
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final Map<String, dynamic> profile;
  final VoidCallback onTap;

  const _ProfileCard({
    required this.profile,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: Colors.grey.shade900,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(profile["image"]),
                ),
                if (profile["isOnline"])
                  Positioned(
                    top: 0,
                    left: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.greenAccent,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        profile["name"],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (profile["isVerified"])
                        const Icon(
                          Icons.verified,
                          color: Colors.greenAccent,
                          size: 16,
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        "${profile["age"]} | Female | ${profile["height"]}",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    profile["bio"],
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.purple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Text("Chat", style: TextStyle(color: Colors.white)),
                  const SizedBox(width: 4),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: Colors.purple,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.favorite, size: 16, color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}