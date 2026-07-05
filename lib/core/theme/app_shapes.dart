import 'package:flutter/material.dart';

abstract final class AppShapes {
  static const double radiusSm = 12;
  static const double radiusMd = 20;
  static const double radiusLg = 28;
  static const double radiusXl = 36;

  static RoundedRectangleBorder get small => RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusSm));

  static RoundedRectangleBorder get medium => RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusMd));

  static RoundedRectangleBorder get large => RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusLg));

  static RoundedRectangleBorder get extraLarge => RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusXl));

  static const RoundedRectangleBorder bottomSheet = RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(radiusXl)),
  );
}
