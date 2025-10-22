// const String DD_MM_YYYY = 'dd/MM/yyyy';

// // extension DateTimeExtension on DateTime {
// //   /// Return a string representing [date] formatted according to our locale
// //   String format([
// //     String pattern = DD_MM_YYYY,
// //     String? locale,
// //   ]) {
// //     if (locale != null && locale.isNotEmpty) {
// //       initializeDateFormatting(locale);
// //     }
// //     return DateFormat(pattern, locale).format(this);
// //   }
// // }

// String getWeekdayAbbreviation(String dateString) {
//   if (dateString.isEmpty) return "";
//   DateTime date = DateTime.parse(dateString);

//   List<String> weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
//   return weekdays[date.weekday - 1];
// }

// String getDayOfMonth(String dateString) {
//   if (dateString.isEmpty) return "";

//   DateTime date = DateTime.parse(dateString);

//   int day = date.day;
//   if (day < 10) return "0$day";
//   return day.toString();
// }

// String getWeekdayAbbreviationFullDate(String dateString) {
//   try {
//     if (dateString.isEmpty) return "";
//     DateTime date = DateFormat(
//       "dd-MMM-yyyy hh:mm a",
//       'en_US',
//     ).parse(dateString.replaceAll(',', ''));
//     List<String> weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
//     return weekdays[date.weekday - 1];
//   } catch (e) {
//     return '';
//   }
// }

// String getDayOfMonthFullDate(String dateString) {
//   try {
//     if (dateString.isEmpty) return "";

//     DateTime date = DateFormat(
//       "dd-MMM-yyyy hh:mm a",
//       'en_US',
//     ).parse(dateString.replaceAll(',', ''));
//     int day = date.day;
//     if (day < 10) return "0$day";
//     return day.toString();
//   } catch (e) {
//     return '';
//   }
// }

// String getYearFromString(String dateString) {
//   try {
//     if (dateString.isEmpty) return "";
//     DateTime date = DateTime.parse(dateString);

//     return date.year.toString();
//   } catch (e) {
//     return '';
//   }
// }

// String getYearFromFullDateString(String dateString) {
//   try {
//     if (dateString.isEmpty) return "";
//     DateTime date = DateFormat(
//       "dd-MMM-yyyy hh:mm a",
//       'en_US',
//     ).parse(dateString.replaceAll(',', ''));
//     return date.year.toString();
//   } catch (e) {
//     return '';
//   }
// }

// String getMonthName(String dateString) {
//   if (dateString.isEmpty) return "";

//   DateTime date = DateTime.parse(dateString);
//   List<String> monthName = [
//     'Jan',
//     'Feb',
//     'Mar',
//     'Apr',
//     'May',
//     'Jun',
//     'Jul',
//     'Aug',
//     'Sep',
//     'Oct',
//     'Nov',
//     'Dec',
//   ];

//   return monthName[date.month - 1];
// }

// String getMonthNameFullDate(String dateString) {
//   try {
//     if (dateString.isEmpty) return "";

//     //     DateTimeFormatter formatter = DateTimeFormat.forPattern("dd-MMM-yyyy").withLocale(Locale.US);
//     // DateTime dateTime = DateTime.parse(dateString, formatter);

//     DateTime date = DateFormat(
//       "dd-MMM-yyyy hh:mm a",
//       'en_US',
//     ).parse(dateString.replaceAll(',', ''));
//     List<String> monthName = [
//       'Jan',
//       'Feb',
//       'Mar',
//       'Apr',
//       'May',
//       'Jun',
//       'Jul',
//       'Aug',
//       'Sep',
//       'Oct',
//       'Nov',
//       'Dec',
//     ];

//     return monthName[date.month - 1];
//   } catch (e) {
//     return '';
//   }
// }

// String convertTime12HourFormat(String time) {
//   if (time.isEmpty) return "";

//   List<String> parts = time.split(':');
//   int hours = int.parse(parts[0]);
//   int minutes = int.parse(parts[1]);

//   // Convert hours to 12-hour format
//   String period = hours >= 12 ? 'PM' : 'AM';
//   hours = hours % 12;
//   if (hours == 0) {
//     hours = 12;
//   }

//   // Format the time in 12-hour format
//   String time12HourFormat =
//       '$hours:${minutes.toString().padLeft(2, '0')} $period';
//   return time12HourFormat;
// }

// String getDateFromString(String dateString) {
//   try {
//     DateTime date = DateFormat(
//       "dd-MMM-yyyy hh:mm a",
//       'en_US',
//     ).parse(dateString.replaceAll(',', ''));
//     String formattedDate = DateFormat("dd-MM-yyyy").format(date);

//     return formattedDate;
//   } catch (e) {
//     return '';
//   }
// }

// String getDateFromStringYYDDMM(String dateString) {
//   try {
//     DateTime date = DateFormat(
//       "dd-MMM-yy hh:mm a",
//       'en_US',
//     ).parse(dateString.replaceAll(',', ''));
//     String formattedDate = DateFormat("yyyy-MM-dd").format(date);

//     return formattedDate;
//   } catch (e) {
//     return '';
//   }
// }

// String getTimeFromString(String dateString) {
//   try {
//     DateTime date = DateFormat(
//       "dd-MMM-yyyy hh:mm a",
//       'en_US',
//     ).parse(dateString.replaceAll(',', ''));
//     String formattedTime = DateFormat("hh:mm a").format(date);

//     return formattedTime;
//   } catch (e) {
//     return '';
//   }
// }

// String getDateReformate(String dateString) {
//   try {
//     DateTime dateTime = DateFormat("yyyy-mm-dd").parse(dateString);

//     String formattedTime = DateFormat("dd-mm-yyyy").format(dateTime);

//     return formattedTime;
//   } catch (e) {
//     return '';
//   }
// }

// String millisecondsToDate(int millisecondsSinceEpoch) {
//   try {
//     DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(
//       millisecondsSinceEpoch,
//     );
//     String formattedDate = '${dateTime.year}-${dateTime.month}-${dateTime.day}';
//     return formattedDate;
//   } catch (e) {
//     return '';
//   }
// }

// String millisecondsToTime(int millisecondsSinceEpoch) {
//   try {
//     DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(
//       millisecondsSinceEpoch,
//     );
//     String st = dateTime.minute < 10 ? '0' : '';
//     String formattedTime = '${dateTime.hour}:$st${dateTime.minute}';
//     return formattedTime;
//   } catch (e) {
//     return '';
//   }
// }

// double getVatPercentage(double price) {
//   var per = (AppUser.vatPercentage / 100) * price;
//   return double.parse(per.toStringAsFixed(2));
// }
