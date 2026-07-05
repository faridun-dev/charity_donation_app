abstract final class AppCurrency {
  static const String code = "TJS";

  static String format(String formattedAmount) => "$formattedAmount $code";
}
