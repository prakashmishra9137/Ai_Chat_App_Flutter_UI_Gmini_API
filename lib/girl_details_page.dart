import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gif_view/gif_view.dart';
import 'chat_details.dart'; // Import the new ChatDetailsPage

class GirlDetailsPage extends StatelessWidget {
  final String name;
  final String image;
  final String desc;

  const GirlDetailsPage({
    super.key,
    required this.name,
    required this.image,
    required this.desc, required String category,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          name,
          style: GoogleFonts.poppins(color: Colors.white, fontSize: 18),
        ),
        backgroundColor: Colors.pinkAccent,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: name,
              child: _buildImage(image),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                desc,
                style: GoogleFonts.openSans(color: Colors.white, fontSize: 16),
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: _buildChatButton(context, name),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(String path) {
    if (path.toLowerCase().endsWith(".gif")) {
      return GifView.asset(
        path,
        fit: BoxFit.cover,
        width: double.infinity,
        height: 300,
      );
    } else {
      return Image.asset(
        path,
        fit: BoxFit.cover,
        width: double.infinity,
        height: 300,
      );
    }
  }

  Widget _buildChatButton(BuildContext context, String girlName) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.pinkAccent, Colors.purpleAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.pinkAccent.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // ✅ ChatDetailsPage पर नेविगेट करें और chatTitle पास करें
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatDetailsPage(chatTitle: girlName),
              ),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 22),
                const SizedBox(width: 12),
                Text(
                  "Let's start chat with $girlName",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}