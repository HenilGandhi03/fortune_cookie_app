import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/screens/share/widgets/share_buttons.dart';
import 'package:fortune_cookie_app/screens/share/widgets/share_card.dart';

class SharePage extends StatefulWidget {
  const SharePage({super.key, required this.fortune});

  final String fortune;

  @override
  State<SharePage> createState() => _SharePageState();
}

class _SharePageState extends State<SharePage> {
  final GlobalKey _shareCardKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff1D1242),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Share Fortune",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: "PlayfairDisplay",
          ),
        ),
      ),
      backgroundColor: const Color(0xff1D1242),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 24),

              Expanded(
                child: RepaintBoundary(
                  key: _shareCardKey,
                  child: ShareCard(fortune: widget.fortune),
                ),
              ),

              const SizedBox(height: 20),

              ShareButtons(fortune: widget.fortune, repaintKey: _shareCardKey),
            ],
          ),
        ),
      ),
    );
  }
}
