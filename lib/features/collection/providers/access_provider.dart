import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccessNotifier extends Notifier<String> {
  @override
  String build() {
    return "Active Listings";
  }

  void selectCategory(String category) {
    state = category;
  }
}

final accessProvider = NotifierProvider<AccessNotifier, String>(
  AccessNotifier.new,
);
