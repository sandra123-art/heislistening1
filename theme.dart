import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CampTheme {
  static const Color backgroundCream = Color(0xFFF9F5F0); 
  static const Color primaryBrown = Color(0xFF8A624A);    
  static const Color softAmber = Color(0xFFD4A373);       
  static const Color textDark = Color(0xFF3E2723);        
  static const Color paperWhite = Color(0xEDFFFFFF);      

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundCream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBrown,
        primary: primaryBrown,
        secondary: softAmber,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.cairo(fontSize: 28, fontWeight: FontWeight.bold, color: textDark),
        titleLarge: GoogleFonts.cairo(fontSize: 20, fontWeight: FontWeight.bold, color: textDark),
        bodyLarge: GoogleFonts.cairo(fontSize: 16, color: textDark, height: 1.6),
        bodyMedium: GoogleFonts.cairo(fontSize: 14, color: textDark.withOpacity(0.8)),
        labelLarge: GoogleFonts.amiri(fontSize: 22, fontWeight: FontWeight.bold, color: primaryBrown),
      ),
      cardTheme: CardThemeData(
        color: paperWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
