import 'dart:ui';
import 'package:flutter/material.dart';

class LoginSignupScreen extends StatefulWidget {
  const LoginSignupScreen({super.key});

  @override
  State<LoginSignupScreen> createState() => _LoginSignupScreenState();
}

class _LoginSignupScreenState extends State<LoginSignupScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF6A11CB),
                  Color(0xFF2575FC),
                ],
              ),
            ),
          ),

          // Overlay for darker contrast
          Container(color: Colors.black.withValues(alpha: .45)),

          // Center Content
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final progress = _controller.value;

                // Glow colors move in a circular gradient
                final gradient = SweepGradient(
                  startAngle: 0.0,
                  endAngle: 6.28, // 360 degrees in radians
                  colors: const [
                    Colors.purple,
                    Colors.blue,
                    Colors.cyan,
                    Colors.purple,
                  ],
                  stops: [
                    progress,
                    (progress + 0.25) % 1,
                    (progress + 0.50) % 1,
                    (progress + 0.75) % 1,
                  ],
                );

                return CustomPaint(
                  painter: GlowBorderPainter(gradient: gradient),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Container(
                        width: 330,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: .12),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: const _LoginSignupContent(),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// 🌟 GLOWING BORDER PAINTER
class GlowBorderPainter extends CustomPainter {
  final SweepGradient gradient;

  GlowBorderPainter({required this.gradient});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final rRect = RRect.fromRectAndRadius(
      rect.deflate(2),
      const Radius.circular(25),
    );

    canvas.drawRRect(rRect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// 🌟 CONTENT INSIDE THE GLASS CARD
class _LoginSignupContent extends StatelessWidget {
  const _LoginSignupContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          "Welcome",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          "Login or create an account",
          style: TextStyle(
            color: Colors.white.withValues(alpha: .8),
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 30),

        GlassTextField(
          hint: "Email",
          icon: Icons.email_outlined,
        ),
        const SizedBox(height: 18),

        GlassTextField(
          hint: "Password",
          icon: Icons.lock_outline,
          isPassword: true,
        ),
        const SizedBox(height: 30),

        GlassButton(text: "Login", onTap: () {}),
        const SizedBox(height: 15),
        GlassButton(text: "Signup", onTap: () {}),
      ],
    );
  }
}

// TEXT FIELD
class GlassTextField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool isPassword;

  const GlassTextField({
    super.key,
    required this.hint,
    required this.icon,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: TextField(
          obscureText: isPassword,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white.withValues(alpha: .12),
            prefixIcon: Icon(icon, color: Colors.white70),
            hintText: hint,
            hintStyle: TextStyle(color: Colors.white.withValues(alpha: .7)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }
}

// BUTTON
class GlassButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const GlassButton({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .13),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withValues(alpha: .25),
              ),
            ),
            child: Center(
              child: Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
