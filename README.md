# Una sorpresa para ti 💗 (Flutter Web / PWA)

App **solo de lectura** para ella, publicada en la nube como aplicación web.
En el iPhone se abre con Safari y se guarda en la pantalla de inicio como una app.
Ella no puede subir ni editar nada: solo ve, escucha, juega y canjea cupones.

Diseño: https://www.figma.com/design/3XtBZEqsowuJa9QtU1x7Dx

## 1. Preparar el proyecto (una sola vez)
```bash
flutter create --platforms=web sorpresa_app
# copia sobre ese proyecto (reemplazando): lib/  assets/  web/  pubspec.yaml
cd sorpresa_app
flutter pub get
flutter run -d chrome        # para verla en tu computador
```
Requiere Flutter 3.22 o superior.

## 2. Poner TU contenido
Todo está en `assets/`:

| Qué | Dónde |
|---|---|
| Fotos (.jpg) | `assets/photos/` |
| Canciones (.mp3) | `assets/music/` |
| Textos, carta, preguntas, historia, cupones, música, fecha, clave | `assets/content.json` |

**Comprime antes de subir** (se descargan por internet la primera vez):
- Fotos: unos 1200–1600 px de ancho, calidad ~80 %.
- Canciones: `ffmpeg -i entrada.mp3 -b:a 128k salida.mp3`

En `content.json`:
- `accessCode` y `accessHint`: la clave de entrada y su pista (ej. `1402` = 14 de febrero).
  Déjala vacía (`""`) si no quieres clave. **Es un candado suave**: la clave viaja
  dentro de la app, así que frena a un curioso pero no es seguridad real.
- `photos`, `letter`, `questions`, `timeline`, `coupons`, `music`, `startDate`: como antes.

## 3. Compilar para web
```bash
flutter build web --release
```
Se genera la carpeta `build/web`.

## 4. Subirla a la nube (Cloudflare Pages, gratis)
1. Crea una cuenta en https://dash.cloudflare.com
2. Entra a *Workers & Pages* > *Create* > *Pages* > subir archivos (*Upload assets / Direct Upload*).
   Los nombres del menú pueden variar un poco.
3. Ponle al proyecto un nombre largo e imposible de adivinar
   (ej. `sorpresa-k7x2-mi-amor`). Tu enlace será `https://ese-nombre.pages.dev`.
4. Arrastra el **contenido** de `build/web` (no la carpeta contenedora) y publica.

Para cambiar algo después: modifica el contenido, vuelve a compilar y sube de nuevo.
Ella ve lo nuevo sin reinstalar nada.

Alternativas: Netlify (también tiene plan gratis) o GitHub Pages
(en repositorio público tus fotos quedarían públicas; no la recomiendo).

## 5. Instrucciones para ella (iPhone)
1. Abre el enlace **en Safari**.
2. Toca el botón *Compartir* y luego *Agregar a pantalla de inicio*.
3. **Cierra Safari y abre siempre desde el ícono nuevo.**
   Safari y el ícono guardan datos por separado: si usa los dos, perderá
   la clave guardada y los cupones ya canjeados.
4. Ingresa la clave una sola vez.

## Cosas a tener en cuenta
- La música suena con la app abierta; Safari puede pausarla al bloquear la pantalla.
- Cupones: *Agregar a mi calendario* descarga un archivo `.ics`; el iPhone ofrece
  "Agregar al calendario". *Avisarle* abre el menú de compartir (WhatsApp, mensajes…).
  Pruébalo en tu propio iPhone si puedes antes de enviárselo.
- Los datos guardados (clave, cupones) viven en el navegador: si ella borra los datos
  de Safari o de la app, se reinician.
- Mantén las fotos y canciones livianas para que cargue rápido.

## Estructura
```
assets/content.json   todo el contenido
assets/photos/        fotos
assets/music/         canciones
web/                  index.html, manifest, íconos, robots.txt
lib/core/             tema, rutas, música, calendario (.ics) y lectura de content.json
lib/widgets/          botones, barra superior, foto, navegación, mini reproductor
lib/screens/          clave, bienvenida, inicio, fotos, carta, preguntas, resultado,
                      música, historia, cupones, más
```
Para actualizar después

Vercel Drop no vuelve a desplegar sobre un proyecto que ya existe. Cada subida crearía un proyecto nuevo con otro enlace, y ella tendría que instalar de nuevo el ícono. Si más adelante quieres cambiar fotos o textos y mantener el mismo enlace, usa la línea de comandos de Vercel:
2. Compila de nuevo la app web para que incluya tus cambios:

bash
flutter build web --release

3. Instala Vercel (solo la primera vez en tu computador). Necesitas tener Node.js instalado: descárgalo en nodejs.org si no lo tienes. Después:

bash
npm i -g vercel
vercel login

El segundo comando abre el navegador para que inicies sesión.

4. Entra a la carpeta compilada y despliega:

bash
cd build/web
vercel --prod

En Windows también puedes escribir cd build\web.