import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fortune_cookie_app/utils/app_colors.dart';
import 'package:fortune_cookie_app/utils/app_size.dart';
import 'package:fortune_cookie_app/utils/share_button.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class ShareButtons extends StatelessWidget {
  const ShareButtons({
    super.key,
    required this.fortune,
    required this.repaintKey,
  });

  final String fortune;
  final GlobalKey repaintKey;

  Future<File> _captureCard() async {
    final boundary =
        repaintKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

    final image = await boundary.toImage(pixelRatio: 4);

    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

    final bytes = byteData!.buffer.asUint8List();

    final dir = await getTemporaryDirectory();

    final file = File('${dir.path}/fortune.png');

    await file.writeAsBytes(bytes);

    return file;
  }

  Future<void> _shareImage() async {
    try {
      final file = await _captureCard();

      await Share.shareXFiles(
        [XFile(file.path)],
        text: fortune,
        subject: 'My Fortune Cookie',
      );
    } catch (e) {
      debugPrint('Share failed: $e');
    }
  }

  Future<void> _shareToTwitter() async {
    final uri = Uri.parse(
      'https://twitter.com/intent/tweet?text=${Uri.encodeComponent(fortune)}',
    );

    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Twitter launch failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Share with",
          style: TextStyle(color: AppColors.white, fontSize: AppSize.fontXL),
        ),
        const SizedBox(height: AppSize.spaceXL),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ShareButton(
              icon: FontAwesomeIcons.whatsapp,
              label: "WhatsApp",
              color: AppColors.whatsapp,
              onTap: _shareImage,
            ),
            ShareButton(
              icon: FontAwesomeIcons.instagram,
              label: "Instagram",
              color: AppColors.instagram,
              onTap: _shareImage,
            ),
            ShareButton(
              icon: FontAwesomeIcons.facebook,
              label: "Facebook",
              color: AppColors.facebook,
              onTap: _shareImage,
            ),
            ShareButton(
              icon: FontAwesomeIcons.xTwitter,
              label: "X",
              color: AppColors.black,
              onTap: _shareToTwitter,
            ),
            ShareButton(
              icon: Icons.more_horiz,
              label: "More",
              color: AppColors.grey,
              onTap: _shareImage,
            ),
          ],
        ),
      ],
    );
  }
}
