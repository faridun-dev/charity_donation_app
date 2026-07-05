import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthChangeNotifier extends ChangeNotifier {
  void notifyAuthChanged() => notifyListeners();
}

final authChangeNotifierProvider = Provider<AuthChangeNotifier>((ref) => AuthChangeNotifier());
