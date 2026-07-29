import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/widgets/fortune_divider.dart';

class HomePageHeader extends StatelessWidget {
  const HomePageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FortuneDivider(),
        // Header Text
        Align(
          alignment: Alignment.center,
          child: const Text(
            "Your Fortune",
            style: TextStyle(
              fontSize: 38,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontFamily: "PlayfairDisplay",
            ),
          ),
        ),

        // Sub Header Text
        Align(
          alignment: Alignment.center,
          child: const Text(
            "Discover a little wisdom for your day!",
            style: TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontFamily: "PlayfairDisplay",
            ),
            textAlign: TextAlign.center,
          ),
        ),

        const SizedBox(height: 20),

        Image(image: AssetImage('assets/images/crystal_ball.png'), height: 160),
      ],
    );
  }
}
