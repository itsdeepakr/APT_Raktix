import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

/// Date/time formatting extensions
extension DateTimeExt on DateTime {
  String get formatted => DateFormat('dd MMM yyyy').format(this);
  String get formattedTime => DateFormat('hh:mm a').format(this);
  String get formattedFull => DateFormat('dd MMM yyyy, hh:mm a').format(this);
  String get dayName => DateFormat('EEEE').format(this);
  String get shortDay => DateFormat('EEE').format(this);
  String get monthDay => DateFormat('dd MMM').format(this);

  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year && month == tomorrow.month && day == tomorrow.day;
  }

  String get relativeDay {
    if (isToday) return 'Today';
    if (isTomorrow) return 'Tomorrow';
    return formatted;
  }
}

/// Currency formatting
extension NumExt on num {
  String get inr => '₹${NumberFormat('#,##,###').format(this)}';
  String get inrDecimal => '₹${NumberFormat('#,##,###.00').format(this)}';
  String get compact => NumberFormat.compact().format(this);
}

/// String extensions
extension StringExt on String {
  String get capitalize =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  String get initials {
    final parts = trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return length >= 2 ? substring(0, 2).toUpperCase() : toUpperCase();
  }
}

/// BuildContext extensions
extension ContextExt on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  Size get screenSize => MediaQuery.sizeOf(this);
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;
  EdgeInsets get padding => MediaQuery.paddingOf(this);
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.shade700 : null,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
