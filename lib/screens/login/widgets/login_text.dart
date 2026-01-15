import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeadlineText extends StatelessWidget {
  final TextAlign textAlign;
  const HeadlineText({super.key, this.textAlign = TextAlign.center});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAlign,
      text: TextSpan(
        style: GoogleFonts.plusJakartaSans(
          fontSize: 36,
          fontWeight: FontWeight.w800,
          height: 1.1,
          color: Colors.white,
        ),
        children: const [
          TextSpan(text: 'Plan the Party.\n'),
          TextSpan(
            text: 'Split the Bill.',
            style: TextStyle(color: Color(0xFFec4913)),
          ),
        ],
      ),
    );
  }
}

class BodyText extends StatelessWidget {
  final TextAlign textAlign;
  const BodyText({super.key, this.textAlign = TextAlign.center});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Discover drinks based on your party size and calculate costs instantly with friends.',
      textAlign: textAlign,
      style: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.white.withValues(alpha: 0.6),
        height: 1.5,
      ),
    );
  }
}
