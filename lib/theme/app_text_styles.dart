import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  AppTextStyles._();

  static final heading1 = GoogleFonts.inter(
    fontSize: 28,
    fontWeight: FontWeight.w700,
  );

  static final heading2 = GoogleFonts.inter(
    fontSize: 22,
    fontWeight: FontWeight.w700,
  );

  static final title = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static final body = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w400,
  );

  static final caption = GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );
}