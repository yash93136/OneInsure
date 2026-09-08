import 'package:flutter/material.dart';

class Advisor {
  final String name;
  final String role;
  final Color avatarColor;
  final double rating;
  final int reviews;
  final int years;
  final List<String> languages;
  final bool online;

  /// True for advisors who don't take instant chat/call — they only
  /// offer slot booking (see "Vikram Singh" in the design).
  final bool bookOnly;
  final String? assetImage;

  const Advisor({
    required this.name,
    required this.role,
    required this.avatarColor,
    required this.rating,
    required this.reviews,
    required this.years,
    required this.languages,
    this.online = true,
    this.bookOnly = false,
    this.assetImage,
  });

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }
}
