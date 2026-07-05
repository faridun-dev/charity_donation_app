String initialsOf(String? name) {
  if (name == null || name.trim().isEmpty) return "?";
  final parts = name.trim().split(RegExp(r"\s+"));
  return parts.take(2).map((part) => part[0].toUpperCase()).join();
}
