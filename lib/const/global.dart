import 'package:intl/intl.dart';

String url = "https://localhost:7077/";

String formatOrderDate(String dateString) {
  try {
    // Parse the date string - handle the format "2025-07-23 09:10:04.426576"
    DateTime date = DateTime.parse(dateString);

    // Format to "Oct 15, 2023" style
    return DateFormat('MMM dd, yyyy').format(date);
  } catch (e) {
    // Return original string if parsing fails
    return dateString;
  }
}
