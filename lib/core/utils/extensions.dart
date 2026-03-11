import 'package:flutter/material.dart';

/// 🔌 AI Vision Journal - Dart Extensions

// ─── STRING EXTENSIONS ───────────────────────────────────────────────
extension StringExtensions on String {
  bool get isValidEmail =>
      RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);

  bool get isValidPhone =>
      RegExp(r'^\d{10}$').hasMatch(replaceAll(RegExp(r'\s+'), ''));

  bool get isValidPassword =>
      length >= 8 &&
      contains(RegExp(r'[A-Z]')) &&
      contains(RegExp(r'[0-9]'));

  String get capitalize =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1).toLowerCase()}';

  String get titleCase => split(' ').map((w) => w.capitalize).join(' ');

  String truncate(int maxLength) =>
      length <= maxLength ? this : '${substring(0, maxLength)}...';

  int get wordCount =>
      trim().isEmpty ? 0 : trim().split(RegExp(r'\s+')).length;

  bool get isNullOrEmpty => isEmpty;
}

// ─── CONTEXT EXTENSIONS ──────────────────────────────────────────────
extension ContextExtensions on BuildContext {
  double get screenWidth  => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  bool   get isSmallScreen => screenWidth < 360;
  bool   get isMediumScreen => screenWidth >= 360 && screenWidth < 414;
  bool   get isLargeScreen => screenWidth >= 414;
  EdgeInsets get padding => MediaQuery.of(this).padding;
  double get bottomPadding => MediaQuery.of(this).padding.bottom;
  double get topPadding => MediaQuery.of(this).padding.top;

  void dismissKeyboard() => FocusScope.of(this).unfocus();

  void showSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

// ─── COLOR EXTENSIONS ────────────────────────────────────────────────
extension ColorExtensions on Color {
  Color withSaturation(double saturation) {
    final hsl = HSLColor.fromColor(this);
    return hsl.withSaturation(saturation.clamp(0.0, 1.0)).toColor();
  }

  Color withLightness(double lightness) {
    final hsl = HSLColor.fromColor(this);
    return hsl.withLightness(lightness.clamp(0.0, 1.0)).toColor();
  }

  Color get lighter => withLightness(HSLColor.fromColor(this).lightness + 0.1);
  Color get darker  => withLightness(HSLColor.fromColor(this).lightness - 0.1);
}

// ─── DATETIME EXTENSIONS ─────────────────────────────────────────────
extension DateTimeExtensions on DateTime {
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }

  bool get isThisWeek {
    final now = DateTime.now();
    return now.difference(this).inDays < 7;
  }

  String get timeAgo {
    final diff = DateTime.now().difference(this);
    if (diff.inMinutes < 1)  return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24)   return '${diff.inHours}h ago';
    if (diff.inDays == 1)    return 'Yesterday';
    if (diff.inDays < 7)     return '${diff.inDays}d ago';
    return '$day/$month/$year';
  }

  String get formattedTime {
    final h = hour.toString().padLeft(2, '0');
    final m = minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $period';
  }
}

// ─── INT EXTENSIONS ──────────────────────────────────────────────────
extension IntExtensions on int {
  Duration get milliseconds => Duration(milliseconds: this);
  Duration get seconds      => Duration(seconds: this);
  Duration get minutes      => Duration(minutes: this);
}

// ─── DOUBLE EXTENSIONS ───────────────────────────────────────────────
extension DoubleExtensions on double {
  double clampToUnit() => clamp(0.0, 1.0).toDouble();
}
