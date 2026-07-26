import 'package:flutter/material.dart';

class FlutterFlowExpandedImageView extends StatelessWidget {
  const FlutterFlowExpandedImageView({super.key, required this.image, this.allowRotation = false, this.tag, this.useHeroAnimation = false});
  final Widget image;
  final bool allowRotation;
  final String? tag;
  final bool useHeroAnimation;
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.black,
        body: GestureDetector(
          onTap: () => Navigator.of(context).maybePop(),
          child: Center(child: InteractiveViewer(child: image)),
        ),
      );
}
