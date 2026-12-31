import 'package:cloud_firestore/cloud_firestore.dart';

class DateTimeParser {
  DateTimeParser._();

  static DateTime? parse(dynamic value) {
    if (value == null) return null;

    if (value is DateTime) return value;

    if (value is Timestamp) return value.toDate();

    if (value is String) return DateTime.tryParse(value);

    return null;
  }
}
