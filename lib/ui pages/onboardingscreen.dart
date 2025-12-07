import 'package:fashion_store/ui%20pages/signupscreen/signup.dart';
import 'package:flutter/material.dart';

class Onboardingscreen extends StatefulWidget {
  const Onboardingscreen({super.key});

  @override
  State<Onboardingscreen> createState() => _OnboardingscreenState();
}

class _OnboardingscreenState extends State<Onboardingscreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    // ⭐ Bounce scale animation for "Welcome!"
    _scaleAnimation = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 180, left: 20),
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              children: [

                // ⭐ Welcome text with scale animation
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Text(
                    "Welcome!",
                    style:
                        TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                  ),
                ),

                Text(
                  "To Fashion Store",
                  style:
                      TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 100),

                Text(
                  'Step into style with FashionX.\nShop clothes, shoes, watches, and \nbags all in one simple app.',
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center,
                )
              ],
            ),
          ),
        ),
      ),

      floatingActionButton: SlideTransition(
        position: _slideAnimation,
        child: SizedBox(
          height: 50,
          width: 300,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Signup()),
              );
            },
            child: Text("Get Started"),
          ),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
