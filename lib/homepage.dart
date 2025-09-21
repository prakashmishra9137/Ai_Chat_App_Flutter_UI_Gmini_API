import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'onboard.dart';
import 'package:gif_view/gif_view.dart';
import 'girl_details_page.dart';
import 'cate_chats_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> girls = [
    {"name": "Bold Girl Kiara Smith", "image": "images/girl.png", "desc": "She's the popular and rich girl on campus with a long black hair and red eyes."},
    {"name": "Julia", "image": "images/girl.png", "desc": "Julia, a strict 45-year-old mother, lives with her 27-year-old son, Elias."},
    {"name": "Miya Mae", "image": "images/girl.png", "desc": "She is your classmate, always hates you like an anime tsundere."},
    {"name": "Aoi Verra", "image": "images/girl.png", "desc": "Aoi Verra, your wife and university professor, strict but caring."},
    {"name": "Miya Mae", "image": "images/girl.png", "desc": "She is your classmate, always hates you like an anime tsundere."},
    {"name": "Miya Mae", "image": "images/girl.png", "desc": "She is your classmate, always hates you like an anime tsundere."},
    {"name": "Miya Mae", "image": "images/girl.png", "desc": "She is your classmate, always hates you like an anime tsundere."},
    {"name": "Miya Mae", "image": "images/girl.png", "desc": "She is your classmate, always hates you like an anime tsundere."},
    {"name": "Miya Mae", "image": "images/girl.png", "desc": "She is your classmate, always hates you like an anime tsundere."},
  ];

  final List<Map<String, dynamic>> categories = const [
    {"name": "Bold", "image": "images/bold.gif", "isOnline": true},
    {"name": "Shy", "image": "images/girl.png", "isOnline": false},
    {"name": "Naughty", "image": "images/naughty.png", "isOnline": true},
    {"name": "Caring", "image": "images/girl.png", "isOnline": true},
    {"name": "Flirty", "image": "images/girl.png", "isOnline": false},
    {"name": "Sporty", "image": "images/girl.png", "isOnline": true},
    {"name": "Mysterious", "image": "images/girl.png", "isOnline": false},
    {"name": "Creative", "image": "images/girl.png", "isOnline": true},
    {"name": "Wise", "image": "images/girl.png", "isOnline": true},
  ];

  String query = "";

  @override
  Widget build(BuildContext context) {
    final filteredGirls = girls.where((girl) {
      final name = girl["name"]!.toLowerCase();
      final desc = girl["desc"]!.toLowerCase();
      final searchLower = query.toLowerCase();
      return name.contains(searchLower) || desc.contains(searchLower);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        toolbarHeight: 50,
        title: Text(
          "Choose Your AI Girl",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
        elevation: 4,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(16),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => query = value),
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Search by name, ID or keyword",
                    hintStyle: const TextStyle(color: Colors.grey),
                    prefixIcon: const Icon(Icons.search, color: Colors.white70),
                    filled: true,
                    fillColor: Colors.grey.shade900,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              _CategoryRow(categories: categories),
              const SizedBox(height: 12),
              GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: filteredGirls.length,
                shrinkWrap: true, // ✅ Important: Makes GridView occupy only needed space
                physics: const NeverScrollableScrollPhysics(), // ✅ Prevents GridView from scrolling independently
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.62,
                ),
                itemBuilder: (context, index) {
                  final girl = filteredGirls[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          transitionDuration: const Duration(milliseconds: 600),
                          pageBuilder: (_, __, ___) => GirlDetailsPage(
                            name: girl["name"]!,
                            image: girl["image"]!,
                            desc: girl["desc"]!,
                            category: girl["category"] ?? "Unknown",
                          ),
                          transitionsBuilder: (_, animation, __, child) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                        ),
                      );
                    },
                    child: Hero(
                      tag: girl["name"]!,
                      child: _GirlCard(
                        name: girl["name"]!,
                        image: girl["image"]!,
                        desc: girl["desc"]!,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  final List<Map<String, dynamic>> categories;

  const _CategoryRow({required this.categories});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CateChatsPage(categoryName: category["name"]!),
                ),
              );
            },
            child: _CategoryCircleCard(
              name: category["name"]!,
              image: category["image"]!,
              isOnline: category["isOnline"] ?? false,
            ),
          );
        },
      ),
    );
  }
}

class _CategoryCircleCard extends StatelessWidget {
  final String name;
  final String image;
  final bool isOnline;

  const _CategoryCircleCard({
    required this.name,
    required this.image,
    this.isOnline = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 35,
                backgroundColor: Colors.white12,
                backgroundImage: AssetImage(image),
              ),
              if (isOnline)
                Positioned(
                  bottom: 0,
                  right: 0,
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
          const SizedBox(height: 8),
          Text(
            name,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _GirlCard extends StatelessWidget {
  final String name;
  final String image;
  final String desc;

  const _GirlCard({
    required this.name,
    required this.image,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Positioned.fill(
              child: image.toLowerCase().endsWith('.gif')
                  ? GifView.asset(image, fit: BoxFit.cover)
                  : Image.asset(image, fit: BoxFit.cover),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.7),
                      Colors.transparent,
                      Colors.black.withOpacity(0.8),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 8,
              right: 8,
              bottom: 8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.lato(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.openSans(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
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