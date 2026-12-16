---
name: publicar-app
description: Lo aprendido publicando una app real en Google Play y App Store con aprobación a la primera - calendario de revisión, cuentas, permisos de Android e iOS, manifiesto de privacidad, notificaciones push, inicio de sesión con Google y Apple, compras dentro de la app, capturas, eliminación de cuenta, versiones y OTA con Expo/EAS, y la prueba final antes de salir. Úsala SIEMPRE antes de responder o recomendar algo sobre publicar, actualizar o preparar una app móvil para las tiendas, o sobre permisos, push o compras en Android e iOS.
argument-hint: "[tema opcional: play, app store, permisos, push, compras, ota, prueba final]"
---

# Publicar en Google Play y App Store

Esta lista salió de publicar **Irvyn** (React Native con Expo y EAS, API propia, Firebase para push y RevenueCat para compras). Pasó la revisión de las dos tiendas a la primera porque cada regla se investigó, se probó y se anotó en Obsidian antes de enviar. Aquí está lo que se puede usar en cualquier app, sin datos privados de Irvyn.

## Cómo responder con esta skill

1. **Lee primero la sección que corresponde** a la pregunta. Si el usuario pasó un tema como argumento, empieza por esa sección.
2. **Recomienda lo que está aquí, tal como está.** Si algo de la pregunta no aparece en esta lista, dilo claro: «Esto no está en la lista probada de Timbre». No lo rellenes con suposiciones.
3. **Las políticas cambian.** La lista se revisó en diciembre de 2026. Si lo que vas a afirmar depende de una fecha, un número o una política (por ejemplo, el `targetSdk` que exige Play o los requisitos de cuenta), confírmalo en la documentación oficial de Apple o Google antes de darlo por cierto, y di la fecha de la fuente.
4. **Adapta al proyecto real.** Antes de recomendar un cambio, busca en el mapa del proyecto (`docs/mapa/`) y en `notas/decisiones.md` cómo lo resolvieron ellos. Si el proyecto no usa Expo, traduce la idea (el permiso, la regla) y no el comando.
5. **Lo que el usuario aprenda en su propia publicación** se anota en la ficha de su área del proyecto, no en este archivo.

## 1. Calendario: la revisión también es parte del plan

- La revisión de Apple y la de Google **ocupan días del calendario**. Cada versión puede demorarse o volver con cambios. No anuncies una fecha sin ese margen.
- Cuenta como listo el **estado «aprobada»** en la consola, no el «enviada».
- Si una tienda se demora, comunica solo la disponibilidad comprobada. Mientras tanto, prueba en privado (TestFlight o pista de prueba de Play). No dupliques la ficha ni cobres por una vía provisional.
- Después de aprobar: salida gradual donde la tienda lo permita y revisión de errores, contactos y compras a las **2, 24 y 72 horas**. Ante una falla grave, detén la expansión y atiende a los afectados primero.
- En Play, revisa en la consola si tu tipo de cuenta exige una **prueba cerrada con testers** antes de pasar a producción, y ponla en el calendario.

## 2. Cuentas de desarrollador

- Apple y Google se revisan **por separado**: titular, cuenta personal u organización, identificador de la app, versiones públicas y de prueba, productos de compra, acceso con Apple o Google, notificaciones y contratos.
- **No cambies el identificador** de la app (`bundleIdentifier`, `package`) para actualizar una app que ya existe: sería otra app.
- Para pasar de persona a empresa: razón social y dirección **idénticas** en el certificado de la empresa y en el D‑U‑N‑S. Sitio web y correo del dominio activos.
- Una **transferencia** de app entre cuentas afecta el acceso con Apple, los certificados, las notificaciones y las compras. Pregunta a soporte, antes de iniciarla, si la app es elegible y cómo se conservan las compras. No cierres la cuenta vieja con operaciones pendientes.
- En App Store Connect, revisa en Business: entidad vendedora, Paid Apps Agreement vigente, formularios fiscales y cuenta bancaria. En Play, el perfil de pagos es aparte de la identidad del desarrollador: confirma cuál recibe las ventas.

## 3. Permisos de Android

- **Pide solo lo que usas.** Las librerías agregan permisos a escondidas a través de sus plugins y manifiestos. Revisa el manifiesto final del build, no solo el tuyo.
- Bloquea los que sobran (en Expo, `android.blockedPermissions`, que inyecta `tools:node="remove"`). En Irvyn se bloquearon:
  - `ACCESS_FINE_LOCATION`: la app pide solo `ACCESS_COARSE_LOCATION` (política de Play de ubicación mínima necesaria). `expo-location` y `react-native-maps` agregaban la precisa.
  - `SYSTEM_ALERT_WINDOW` (superposición).
  - `READ_EXTERNAL_STORAGE`, `WRITE_EXTERNAL_STORAGE`, `READ_MEDIA_IMAGES`, `READ_MEDIA_VIDEO` y `READ_MEDIA_AUDIO`: las fotos se eligen con el **selector del sistema**, que no necesita permiso de lectura. La cámara sí conserva su permiso.
- Con ubicación aproximada, no muestres falsa precisión (distancias de «10 m») y deja que la persona confirme un punto exacto a mano cuando lo necesites.
- Los cambios del manifiesto **exigen un build nuevo** (AAB). Una OTA no cambia permisos.
- Mantén `targetSdkVersion` y `compileSdkVersion` en lo que Play exige para apps nuevas y actualizaciones. En diciembre de 2026 era 36 (Android 16), obligatorio desde el 31 de agosto de 2026. Confírmalo en la fuente oficial.

## 4. iOS: textos de permisos y privacidad

- **Un texto concreto por permiso** que diga para qué se usa: `NSLocationWhenInUseUsageDescription`, `NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription` y `NSMicrophoneUsageDescription` si grabas video con sonido. Ejemplo: «usa la cámara para que tomes fotos de tu comercio y tus productos».
- Trampa real: con `microphonePermission: false` en `expo-image-picker`, el plugin **borra** `NSMicrophoneUsageDescription` y App Store Connect rechaza el build (error 90683). Si grabas video, deja el texto del micrófono.
- **`supportsTablet: false`** si la app es solo para teléfono en vertical. Con `true`, Apple la prueba en iPad y exige capturas de iPad.
- **Manifiesto de privacidad** (obligatorio desde mayo de 2024): declara las APIs de «motivo requerido» que usan tus librerías (UserDefaults, FileTimestamp, SystemBootTime, DiskSpace en el caso de MMKV, AsyncStorage y React Native) y **los datos que de verdad recoges**, con su propósito. `NSPrivacyTracking: false` solo si no rastreas a nadie entre apps.
- La misma lista de datos debe coincidir con la etiqueta de privacidad de App Store Connect y con la sección **Seguridad de los datos** de Play. Si una dice algo que la otra no, corrígelo antes de enviar.
- `ITSAppUsesNonExemptEncryption: false` solo si tu app no usa cifrado propio fuera de lo exento (HTTPS normal es exento). Te ahorra la pregunta en cada envío.
- No declares `associatedDomains` (enlaces universales) si tu servidor no publica `apple-app-site-association` y la app no maneja esas rutas. Nunca apuntes a un dominio que no es tuyo.
- Notificaciones en segundo plano: `UIBackgroundModes: ['remote-notification']`.

## 5. Inicio de sesión con Google y Apple

- Si ofreces Google en iPhone, Apple pide una opción de acceso equivalente que cuide la privacidad. Irvyn lo resolvió con **Iniciar sesión con Apple** (en Expo, `usesAppleSignIn: true` y `expo-apple-authentication`), visible solo en iPhone.
- El correo oculto de Apple (`@privaterelay.appleid.com`) se muestra como «Cuenta de Apple», no como un correo largo.
- **Google en Android, error código 10:** casi siempre el SHA‑1 no coincide. Play firma la app con su propio certificado (Play App Signing), distinto del de subida. Descarga el APK de esa versión desde Play Console, mira su huella con `apksigner verify --print-certs` y regístrala en Firebase o Google Cloud.
- **Modo invitado:** deja ver el contenido sin cuenta y pide la cuenta solo cuando la acción la necesita (seguir, dar me gusta, publicar). La persona que revisa puede recorrer la app sin registrarse.

## 6. Notificaciones push (Android e iOS)

Configurarlas bien lleva más tiempo del que parece. Pruébalas siempre en **teléfonos reales** de los dos sistemas.

- **Permiso con motivo y en contexto:** pídelo cuando la persona entiende para qué sirve (por ejemplo, al reservar una cita), no al abrir la app. Si lo niega o silenció el canal, muéstrale dónde activarlo y qué avisos se pierde.
- **Android:** un **canal por tipo** de aviso (por ejemplo, citas aparte), para que la persona silencie solo lo que no quiere. Icono pequeño propio (silueta blanca sobre transparente) y color de acento. Sin icono propio, Android muestra un cuadro blanco.
- **iOS con la app abierta:** el aviso no se muestra solo. Decide qué tipos se presentan en primer plano y evita duplicados (con un identificador por aviso).
- **El token cambia:** escucha la renovación (`onTokenRefresh` en Firebase), envíalo al servidor y vuelve a suscribir los temas (topics).
- **Suscripciones desde el servidor:** cuando alguien sigue o deja de seguir algo, el servidor suscribe o retira sus tokens del tema. No dependas solo de la app.
- **Respeta horarios y frecuencia:** envía en horario útil y pon un tope (por ejemplo, un aviso cada 24 horas por remitente). Un aviso de algo que pasa por revisión se envía cuando queda aprobado, no antes.
- **Con Firebase en iOS**, el envío depende de la configuración de APNs en el proyecto de Firebase. Compruébalo con un envío real a un iPhone antes de enviar a revisión.

## 7. Compras, cobros y precios

- Lo digital que se usa dentro de la app se vende con las **compras de la tienda** (en Irvyn, RevenueCat sobre la tienda de Apple y la de Google).
- **Nada de cobros externos dentro de la app:** ni enlaces, ni botones, ni menciones en los textos legales que muestra la app. Si tienes otro canal de pago, va en tu web y fuera de la app.
- Prueba en el entorno de pruebas de la tienda: compra, cancelar el diálogo, restaurar, vencimiento, volver a comprar y reembolso. Comprueba que se activa **una sola vez** y para la cuenta correcta, y que una compra de prueba no cuenta como ingreso.
- Una compra de prueba no prueba el depósito. Concilia la primera venta real con el informe de la tienda y luego con el abono en el banco.
- La comisión de la tienda y los impuestos dependen de tu programa y tu país: pide al contador un ejemplo escrito con un precio real (precio, impuestos, comisión, retenciones y neto) antes de presupuestar.

## 8. Ficha de la tienda, privacidad y eliminación de cuenta

- **Capturas:** App Store 1320×2868 (iPhone de 6,9"); Google Play 1080×1920 más el gráfico de funciones de 1024×500. Seis por tienda funcionó bien.
- **Sin «gratis», «#1» ni precios en las capturas.** Las políticas de las tiendas lo restringen.
- **Política de privacidad y términos** con URL pública.
- **Eliminar cuenta dentro de la app** y también una **página web pública** para pedirlo sin instalar la app (Play pide ese enlace).
- **Instrucciones para la revisión:** explica cómo probar las funciones que piden cuenta o datos especiales. Revisa capturas, enlaces y términos antes de cada envío.

## 9. Versiones y OTA con Expo y EAS

- `appVersionSource: "remote"` y `autoIncrement` en el perfil de producción: EAS sube el número de build solo.
- **Si versionas la carpeta `android/`,** el nombre visible sale de `android/app/build.gradle`, no de `version` en `app.config.ts`. Súbelo en los dos lugares.
- El envío automático de EAS a Play va a la pista que diga `eas.json` (`submit.production.android.track`). Si es `internal`, los testers de la prueba cerrada no la ven: usa «Promover versión» en Play Console.
- **Una OTA solo cambia JavaScript y recursos.** Permisos, plugins nativos, iconos o librerías nativas nuevas exigen un build nuevo.
- **Publica las OTA con un script que fije el entorno de producción** (`eas update --environment production`). Un `eas update` a mano sin esa opción salió con la API de pruebas y la app quedó «Sin conexión». Antes de publicar, compara la configuración pública (`npx expo config --type public`) con la del manifiesto activo.
- Expo Router empaqueta **toda ruta bajo `app/`**, también las de prueba. Quítalas antes de exportar.
- La OTA se exporta del **árbol de trabajo**, no del commit: `git status` limpio y sin marcas de conflicto antes de publicar.
- Si conviven celulares con dos `runtimeVersion`, cada arreglo sale dos veces, una por runtime, desde su rama. En Windows, publícalas una tras otra, no a la vez.
- **Si una OTA cierra la app al abrir,** primero vuelve a la anterior (`eas update:republish --group <anterior>`) y después arreglas. En Irvyn pasó con una función normal llamada dentro de un worklet de Reanimated: en iOS cerraba la app al abrir.
- Para saber si una OTA de verdad está activa, compara el SHA‑256 del bundle local con `launchAsset.hash` del manifiesto que entrega Expo. Que exista `dist/` solo prueba que se generó.

## 10. Prueba final antes de enviar

- Instala **desde cero** y **actualiza desde la versión anterior** en TestFlight y en la pista de prueba de Play.
- Prueba en un teléfono económico y con datos móviles, no solo con wifi.
- Recorre: acceso con cuenta existente, uso como invitado, crear cuenta, las funciones principales, enlaces externos, notificaciones, compras y soporte.
- **No publiques** si el vendedor o el beneficiario de pagos no están confirmados, si falla el acceso de cuentas existentes, si hay cobros duplicados o si la compra no entrega lo pagado.
