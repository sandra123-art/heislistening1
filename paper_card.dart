import 'package:flutter/material.dart';
import 'package:he_is_listening/app/constants/theme.dart';

class GlassPaperCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const GlassPaperCard({Key? key, required this.child, this.padding = const EdgeInsets.all(20)}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: CampTheme.paperWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.7), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: CampTheme.primaryBrown.withOpacity(0.03),
            blurRadius: 12,
            offset: const Offset(0, 6),
          )
        ]
      ),
      child: child,
    );
  }
}
