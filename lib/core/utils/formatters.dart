import 'package:intl/intl.dart';

class Formatters {
  Formatters._();

  /// Formats a number with thousand separators
  static String formatNumber(num value, {int decimalPlaces = 0}) {
    final formatter = NumberFormat('#,##0${decimalPlaces > 0 ? '.${'0' * decimalPlaces}' : ''}');
    return formatter.format(value);
  }

  /// Formats currency
  static String formatCurrency(num value, {String symbol = '\$', int decimalPlaces = 2}) {
    final formatter = NumberFormat('#,##0.${('0' * decimalPlaces)}');
    return '$symbol${formatter.format(value)}';
  }

  /// Formats percentage
  static String formatPercentage(num value, {int decimalPlaces = 0}) {
    final formatter = NumberFormat('#,##0${decimalPlaces > 0 ? '.${'0' * decimalPlaces}' : ''}');
    return '${formatter.format(value)}%';
  }

  /// Formats file size
  static String formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(2)} KB';
    } else if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    } else {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
  }

  /// Formats phone number (US format)
  static String formatPhoneNumber(String phone) {
    final cleaned = phone.replaceAll(RegExp(r'\D'), '');
    if (cleaned.length == 10) {
      return '(${cleaned.substring(0, 3)}) ${cleaned.substring(3, 6)}-${cleaned.substring(6)}';
    } else if (cleaned.length == 11 && cleaned.startsWith('1')) {
      return '+1 (${cleaned.substring(1, 4)}) ${cleaned.substring(4, 7)}-${cleaned.substring(7)}';
    }
    return phone;
  }

  /// Formats credit card number
  static String formatCreditCard(String cardNumber) {
    final cleaned = cardNumber.replaceAll(RegExp(r'\s'), '');
    final buffer = StringBuffer();
    for (int i = 0; i < cleaned.length; i++) {
      if (i > 0 && i % 4 == 0) {
        buffer.write(' ');
      }
      buffer.write(cleaned[i]);
    }
    return buffer.toString();
  }

  /// Formats date to dd/MM/yyyy
  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  /// Formats date to custom format
  static String formatDateCustom(DateTime date, String format) {
    return DateFormat(format).format(date);
  }

  /// Formats time to HH:mm
  static String formatTime(DateTime time) {
    return DateFormat('HH:mm').format(time);
  }

  /// Formats date and time to dd/MM/yyyy HH:mm
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
  }

  /// Formats duration to human readable format
  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }

  /// Capitalizes first letter of each word
  static String capitalizeWords(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }

  /// Truncates text with ellipsis
  static String truncate(String text, int maxLength, {String ellipsis = '...'}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}$ellipsis';
  }

  /// Masks sensitive information (e.g., credit card, email)
  static String maskString(String text, {int visibleStart = 4, int visibleEnd = 4, String maskChar = '*'}) {
    if (text.length <= visibleStart + visibleEnd) return text;
    final start = text.substring(0, visibleStart);
    final end = text.substring(text.length - visibleEnd);
    final masked = maskChar * (text.length - visibleStart - visibleEnd);
    return '$start$masked$end';
  }
}

