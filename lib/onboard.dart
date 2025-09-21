import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gif_view/gif_view.dart';
import 'package:audioplayers/audioplayers.dart';
import 'login.dart';
import 'signup.dart';
import 'homepage.dart';
import 'main.dart'; // Import for BottomNavPage

class OnboardPage extends StatefulWidget {
  const OnboardPage({super.key});

  @override
  State<OnboardPage> createState() => _OnboardPageState();
}

class _OnboardPageState extends State<OnboardPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _buttonsFadeAnimation;

  final AudioPlayer _bgmPlayer = AudioPlayer();
  final AudioPlayer _tapPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();

    // Animations
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOut),
        );
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);

    _buttonsFadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
      ),
    );

    _controller.forward();

    // Play background music
    _playBackgroundMusic();

    // ✅ Preload tap sound (for instant playback)
    _tapPlayer.setReleaseMode(ReleaseMode.stop);
    _tapPlayer.setSource(AssetSource('audio/tap_sound.mp3'));
  }

  Future<void> _playBackgroundMusic() async {
    await _bgmPlayer.setReleaseMode(ReleaseMode.loop);
    await _bgmPlayer.play(
      AssetSource('audio/futuristic_ambient.mp3'),
      volume: 0.4,
    );
  }

  Future<void> _playTapSound() async {
    await _tapPlayer.seek(Duration.zero); // reset to start
    await _tapPlayer.resume(); // play instantly (no lag)
    await _tapPlayer.setVolume(0.2);
  }

  @override
  void dispose() {
    _bgmPlayer.dispose();
    _tapPlayer.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          GifView.asset(
            "images/bg.gif",
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.7),
                  Colors.black.withOpacity(0.4),
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
          Container(
            height: MediaQuery.of(context).padding.top + 20,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.25),
                  Colors.black.withOpacity(0.05),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(flex: 3),

                  // Logo + Texts
                  SlideTransition(
                    position: _slideAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Hero(
                            tag: "appLogo",
                            child: ClipOval(
                              child: Image.asset(
                                "images/logo.png",
                                height: 150,
                                width: 150,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "Welcome to MyApp",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 30,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Your AI companion for chat and more",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.openSans(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 80),

                  // Buttons
                  FadeTransition(
                    opacity: _buttonsFadeAnimation,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _animatedButton(
                                text: "Login",
                                icon: Icons.login,
                                onTap: () {
                                  _playTapSound();
                                  Navigator.push(
                                    context,
                                    _buildBlurPageTransition(AuthPage()),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _animatedButton(
                                text: "Sign Up",
                                icon: Icons.person_add,
                                onTap: () {
                                  _playTapSound();
                                  Navigator.push(
                                    context,
                                    _buildBlurPageTransition(SignupPage()),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _animatedButton(
                          text: "Login as Guest",
                          icon: Icons.person_outline,
                          onTap: () {
                            _playTapSound();
                            Navigator.push(
                              context,
                              _buildSimplePageTransition(BottomNavPage()),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Blur + Fade + Scale Transition (for Login & Sign Up)
  PageRouteBuilder _buildBlurPageTransition(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        var fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeInOut),
        );
        var scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
        );
        var blurAnimation = Tween<double>(begin: 0.0, end: 6.0).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeInOut),
        );

        return AnimatedBuilder(
          animation: animation,
          builder: (context, childWidget) {
            return Stack(
              children: [
                // Background blur
                BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: blurAnimation.value,
                    sigmaY: blurAnimation.value,
                  ),
                  child: Container(color: Colors.black.withOpacity(0)),
                ),
                // Page transition
                FadeTransition(
                  opacity: fadeAnimation,
                  child: ScaleTransition(
                    scale: scaleAnimation,
                    child: child,
                  ),
                ),
              ],
            );
          },
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 700),
    );
  }

  // ✅ Simple Fade + Scale Transition (for Guest Login)
  PageRouteBuilder _buildSimplePageTransition(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        var fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeInOut),
        );
        var scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
        );

        return FadeTransition(
          opacity: fadeAnimation,
          child: ScaleTransition(
            scale: scaleAnimation,
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 600),
    );
  }

  // Gradient Button
  Widget _gradientButton(String text, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.pinkAccent, Colors.blueAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.redAccent.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(width: 10),
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Animated Button
  Widget _animatedButton({
    required String text,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 150),
        scale: 1.0,
        child: _gradientButton(text, icon),
      ),
    );
  }
}