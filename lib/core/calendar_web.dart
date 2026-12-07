import 'dart:js_interop';

import 'package:web/web.dart' as web;

String _p(int n) => n.toString().padLeft(2, '0');
String _day(DateTime d) => '${d.year}${_p(d.month)}${_p(d.day)}';
String _stamp(DateTime d) =>
    '${_day(d)}T${_p(d.hour)}${_p(d.minute)}${_p(d.second)}Z';
String _esc(String s) => s
    .replaceAll('\\', '\\\\')
    .replaceAll(';', '\\;')
    .replaceAll(',', '\\,')
    .replaceAll('\n', '\\n');

/// Crea un evento de todo el día con recordatorio a las 9:00 y lo descarga como .ics
Future<void> addToCalendar({
  required String title,
  required String description,
  required DateTime date,
}) async {
  final end = date.add(const Duration(days: 1));
  final ics = [
    'BEGIN:VCALENDAR',
    'VERSION:2.0',
    'PRODID:-//Sorpresa//ES',
    'BEGIN:VEVENT',
    'UID:${date.millisecondsSinceEpoch}-${title.hashCode}@sorpresa',
    'DTSTAMP:${_stamp(DateTime.now().toUtc())}',
    'DTSTART;VALUE=DATE:${_day(date)}',
    'DTEND;VALUE=DATE:${_day(end)}',
    'SUMMARY:${_esc(title)}',
    'DESCRIPTION:${_esc(description)}',
    'BEGIN:VALARM',
    'ACTION:DISPLAY',
    'DESCRIPTION:${_esc(title)}',
    'TRIGGER:PT9H',
    'END:VALARM',
    'END:VEVENT',
    'END:VCALENDAR',
  ].join('\r\n');

  final blob = web.Blob(
    [ics.toJS].toJS,
    web.BlobPropertyBag(type: 'text/calendar;charset=utf-8'),
  );
  final url = web.URL.createObjectURL(blob);
  final a = web.document.createElement('a') as web.HTMLAnchorElement
    ..href = url
    ..download = 'cupon-de-amor.ics';
  web.document.body!.append(a);
  a.click();
  a.remove();
  Future.delayed(const Duration(seconds: 2), () => web.URL.revokeObjectURL(url));
}
