const _months = [
  'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
  'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre'
];

String formatShort(DateTime d) => '${d.day} de ${_months[d.month - 1]}';
String formatDate(DateTime d) => '${formatShort(d)} de ${d.year}';

String daysLabel(int days) => days == 1 ? 'día de amor' : 'días de amor';
