import 'package:flutter/material.dart';

class FortuneButton extends StatelessWidget {
  const FortuneButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.only(top: 20),
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: const Color(0xffFFF9F0),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: const Color(0xffF4C66C), width: 3),
              boxShadow: [
                BoxShadow(color: Colors.purple.withOpacity(.5), blurRadius: 20),
              ],
            ),
            child: const Center(
              child: Icon(
                Icons.auto_awesome_sharp,
                size: 40,
                color: Color(0xffF4C66C),
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),
        const Text(
          "Tap the button to reveal your fortune!",
          style: TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontFamily: "PlayfairDisplay",
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
