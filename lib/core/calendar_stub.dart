import 'package:share_plus/share_plus.dart';

Future<void> addToCalendar({
  required String title,
  required String description,
  required DateTime date,
}) async {
  await Share.share('$title\n$description');
}
