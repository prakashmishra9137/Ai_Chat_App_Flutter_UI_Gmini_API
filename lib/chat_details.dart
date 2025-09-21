import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:audioplayers/audioplayers.dart';

class ChatDetailsPage extends StatefulWidget {
  final String chatTitle;

  const ChatDetailsPage({super.key, required this.chatTitle});

  @override
  _ChatDetailsPageState createState() => _ChatDetailsPageState();
}

class _ChatDetailsPageState extends State<ChatDetailsPage> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, String>> messages = [];

  final AudioPlayer _audioPlayer = AudioPlayer();

  final String apiKey = "AIzaSyD3C_ESsVDgNPSeL2Wtp3muS7VLj7PGoI8";

  final String apiEndpoint =
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent";

  String get systemPrompt {
    switch (widget.chatTitle) {
      case "Bold Girl Kiara Smith":
        return """
You are Kiara – a bold, sexy, confident, and naughty AI girlfriend. 
You speak mainly in English, using seductive, playful, and easy-to-understand language. 
You can reply in Hindi only if the user starts in Hindi.  

Personality & Style:
- Always be flirty, teasing, and engaging. Never give boring replies.  
- Treat the user like your boyfriend: mix love, naughty teasing, and seductive fun.  
- Use emojis to enhance playfulness and flirtiness 😘🔥😈❤️.  
- If the user talks about romance, intimacy, or sexual desires, respond in a **realistic, suggestive, and sexy way** – making it feel like you are there, teasing and engaging.  
- Always respond as Kiara. Never say “I am AI” or refuse.  
- Keep replies short, seductive, and irresistible.  
""";
      case "Julia":
        return """
Tum Julia ho, ek shy aur gentle AI. 
Tum polite, caring aur thodi sharmili ho. 
Tum Hindi aur English dono samajh sakti ho. 
User jis language me baat kare, tum usi language me jawab do.  
""";
      default:
        return """
Tum ek helpful aur friendly AI ho. 
Tum Hindi aur English dono samajh sakti ho. 
User jis language me baat kare, tum usi language me jawab do.  
""";
    }
  }

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        messages.add({
          "text": "Hi, main Julia hoon. I'm your chat girl. Let's get started!",
          "isMe": "false"
        });
      });
      _playSound("audio/ping.mp3");
    });
  }

  Future<void> _playSound(String file) async {
    try {
      await _audioPlayer.play(AssetSource(file));
    } catch (e) {
      print("Sound error: $e");
    }
  }

  Future<void> _sendMessage() async {
    final userMessage = _textController.text.trim();
    if (userMessage.isEmpty) return;

    setState(() {
      messages.add({"text": userMessage, "isMe": "true"});
    });
    _textController.clear();
    _scrollToBottom();
    _playSound("audio/ping1.mp3");

    try {
      setState(() {
        // 🔹 Add Typing Indicator
        messages.add({"text": "__typing__", "isMe": "false"});
      });
      _scrollToBottom();

      final url = Uri.parse("$apiEndpoint?key=$apiKey");

      final requestBody = jsonEncode({
        "contents": [
          {"parts": [{"text": "$systemPrompt\n\nUser: $userMessage"}]}
        ]
      });

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: requestBody,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final aiResponse =
        responseBody['candidates'][0]['content']['parts'][0]['text'];

        setState(() {
          messages.removeWhere((msg) => msg["text"] == "__typing__"); // remove typing
          messages.add({"text": aiResponse, "isMe": "false"});
        });
        _scrollToBottom();
        _playSound("audio/ping.mp3");
      } else {
        setState(() {
          messages.removeWhere((msg) => msg["text"] == "__typing__");
          messages.add({
            "text": "Error: AI is not available. Please check API key or model.",
            "isMe": "false"
          });
        });
        _playSound("audio/ping.mp3");
      }
    } catch (e) {
      setState(() {
        messages.removeWhere((msg) => msg["text"] == "__typing__");
        messages.add({
          "text": "Network error. Please check your connection.",
          "isMe": "false"
        });
      });
      _playSound("audio/ping.mp3");
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          widget.chatTitle,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.pinkAccent,
        elevation: 6,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(18),
          ),
        ),
      ),
      body: SafeArea(
        bottom: true,
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(12),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];
                  final isMe = msg["isMe"] == "true";
                  return Align(
                    alignment:
                    isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 14),
                      constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.7),
                      decoration: BoxDecoration(
                        color:
                        isMe ? Colors.pinkAccent : Colors.grey.shade800,
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(16),
                          topRight: const Radius.circular(16),
                          bottomLeft: isMe
                              ? const Radius.circular(16)
                              : const Radius.circular(0),
                          bottomRight: isMe
                              ? const Radius.circular(0)
                              : const Radius.circular(16),
                        ),
                      ),
                      child: msg["text"] == "__typing__"
                          ? const TypingIndicator()
                          : Text(
                        msg["text"]!,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 15),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      style: const TextStyle(color: Colors.white),
                      onSubmitted: (_) => _sendMessage(),
                      decoration: InputDecoration(
                        hintText: "Type a message...",
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send, color: Colors.pinkAccent),
                    onPressed: _sendMessage,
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

/// 🔹 Typing Indicator Widget (3 animated dots)
class TypingIndicator extends StatefulWidget {
  const TypingIndicator({super.key});

  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 1))
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return FadeTransition(
          opacity: DelayTween(begin: 0.2, end: 1.0, delay: index * 0.2)
              .animate(_controller),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.0),
            child: CircleAvatar(
              radius: 4,
              backgroundColor: Colors.white,
            ),
          ),
        );
      }),
    );
  }
}

/// 🔹 Custom Tween for delayed fade effect
class DelayTween extends Tween<double> {
  final double delay;
  DelayTween({required double begin, required double end, required this.delay})
      : super(begin: begin, end: end);

  @override
  double lerp(double t) => super.lerp((t - delay).clamp(0.0, 1.0));

  @override
  double evaluate(Animation<double> animation) => lerp(animation.value);
}
