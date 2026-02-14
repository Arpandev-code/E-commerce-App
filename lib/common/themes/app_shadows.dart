import 'package:flutter/material.dart';

/// Shadow definitions for the app
class AppShadows {
  AppShadows._();

  /// Soft shadow for cards
  static List<BoxShadow> get soft => [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 10,
      spreadRadius: 0,
      offset: const Offset(0, 2),
    ),
  ];

  /// Medium shadow for elevated components
  static List<BoxShadow> get medium => [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 15,
      spreadRadius: 0,
      offset: const Offset(0, 4),
    ),
  ];

  /// Strong shadow for modals and dialogs
  static List<BoxShadow> get strong => [
    BoxShadow(
      color: Colors.black.withOpacity(0.15),
      blurRadius: 25,
      spreadRadius: 0,
      offset: const Offset(0, 8),
    ),
  ];

  /// Multiple layered shadows for depth
  static List<BoxShadow> get layered => [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 20,
      spreadRadius: 0,
      offset: const Offset(0, 8),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 10,
      spreadRadius: 0,
      offset: const Offset(0, 2),
    ),
  ];

  /// Bottom navigation shadow
  static List<BoxShadow> get bottomNav => [
    BoxShadow(
      color: Colors.black.withOpacity(0.06),
      blurRadius: 12,
      spreadRadius: 0,
      offset: const Offset(0, -2),
    ),
  ];
}
