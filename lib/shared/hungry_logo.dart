import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class HungryLogo extends StatelessWidget {
  final double fontsize;
  final Color color;
  const HungryLogo({super.key, required this.fontsize, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Hungry?",
      style: GoogleFonts.luckiestGuy(
        color: color,
        fontSize: fontsize,
        height: 1,
      ),
    );
  }
}
