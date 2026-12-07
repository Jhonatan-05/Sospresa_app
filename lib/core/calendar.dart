// En web descarga un archivo .ics (el iPhone lo abre con "Agregar al calendario").
// En móvil nativo comparte el texto del evento.
export 'calendar_stub.dart' if (dart.library.js_interop) 'calendar_web.dart';
