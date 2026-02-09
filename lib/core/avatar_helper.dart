import 'package:flutter/material.dart';

class AvatarHelper {
  static Color avatarColor(int index) {
    return Colors.primaries[index % Colors.primaries.length];
  }

  static IconData avatarIcon(int index) {
    final icons = [
      Icons.person,
      Icons.person_outline,
      Icons.face,
      Icons.tag_faces,
      Icons.sentiment_satisfied,
    ];
    return icons[index % icons.length];
  }
}