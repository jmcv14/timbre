# Tarea: Guardar productos en favoritos (EJEMPLO)

> Ejemplo inventado de una tarea de nivel 2 (grande o riesgosa) de punta a punta, para que veas cómo queda una tarjeta real. El proyecto es una tienda en línea ficticia. Timbre hace casi todo ella misma; solo delega dos cosas: la app en paralelo (con el contrato de la API ya fijado) y una revisión de seguridad con ojos frescos.

**Nivel:** 2
**Estado:** cerrada

## Conversación

> [!usuario] para recepcion · 2026-01-15 09:02 · pedido
> Quiero que la gente pueda guardar productos en favoritos y verlos después.

> [!recepcion] para usuario · 2026-01-15 09:08 · pregunta
> Jefe, esto es nivel 2 (toca la base de datos). Antes de seguir: ¿favoritos solo con cuenta, o también invitados (se pierden al cambiar de celular)?

> [!usuario] para recepcion · 2026-01-15 09:15 · aprobado
> Solo con cuenta. Y máximo 200 por persona.

> [!recepcion] para usuario · 2026-01-15 09:30 · propuesta
> Plan listo abajo. Crea la tabla `Favorites` (cambia el esquema). ¿Te doy el visto bueno para seguir?

> [!usuario] para recepcion · 2026-01-15 09:32 · aprobado
> Dale.

> [!recepcion] para frontend · 2026-01-15 09:50 · pedido
> Pixelito, la API ya está definida en Plan (endpoints y errores). Haz el corazón y la pestaña; yo hago la API en paralelo. Un commit por parte.

> [!frontend] para recepcion · 2026-01-15 10:40 · hecho
> Corazón y pestaña listos, con skeleton y estado vacío. Probado en Android. Dos commits.

> [!recepcion] para seguridad · 2026-01-15 11:00 · pedido
> Candado, revisa el código de `FavoritesController` (mira el diff, no mi resumen). Toca datos de usuarios.

> [!seguridad] para recepcion · 2026-01-15 11:12 · objecion
> Ojo: el endpoint de listar filtraba por `userId` del parámetro. Debe salir del token. Severidad alta.

> [!recepcion] para seguridad · 2026-01-15 11:20 · aprobado
> Corregido: sale del token y agregué una prueba que lo verifica.

> [!recepcion] para usuario · 2026-01-15 12:10 · hecho
> Jefe, favoritos listo: solo con cuenta, máximo 200. Criterios en verde. En iPhone no pude probarlo: revisa teclado y gesto de volver.

## Requisitos y criterios de aceptación

**Objetivo:** que una persona con cuenta guarde productos para volver a verlos.

- **R1.** Con sesión iniciada, tocar el corazón guarda o quita el producto de favoritos.
- **R2.** Un invitado que toca el corazón ve la invitación a crear cuenta.
- **R3.** Máximo 200 favoritos por cuenta (lo valida la API).
- **R4.** La pestaña «Favoritos» del perfil los lista, el más reciente primero.
- **R5.** Si se borra un producto, desaparece de los favoritos.

**Criterios:**
- *Dado* un usuario con 200 favoritos, *cuando* intenta guardar otro, *entonces* ve «Llegaste al máximo de 200 favoritos».
- *Dado* un invitado, *cuando* toca el corazón, *entonces* ve la invitación a crear cuenta y no se guarda nada.

**Fuera de alcance:** compartir listas de favoritos, avisos de cambio de precio.

## Plan

- **Base de datos:** tabla `Favorites(UserId, ProductId, CreatedAt)`, índice único `(UserId, ProductId)`, cascada al borrar el producto. Migración `AddFavorites`.
- **API (Timbre):** `POST/DELETE /api/favorites/{productId}` y `GET /api/favorites`. El usuario sale del token. 409 al pasar de 200.
- **App (Pixelito, en paralelo):** corazón vacío o lleno arriba a la derecha de la ficha, con actualización optimista y reversión si falla. Pestaña en el perfil con skeleton, estado vacío («Aún no tienes favoritos») y error con «Reintentar».
- **Revisión:** Candado revisa el controlador al final (datos de usuarios).

## Hecho

- Migración `AddFavorites`, endpoints con pruebas, corazón en la ficha y pestaña en el perfil.
- 14 pruebas nuevas, todas en verde. Hallazgo de seguridad corregido.

## Para las notas
- `docs/mapa/ficha-del-producto.md`: el corazón vive en `ProductHeader.tsx`, con actualización optimista.
- `docs/mapa/perfil.md`: nueva pestaña «Favoritos».
- `notas/decisiones.md`: favoritos solo con cuenta, máximo 200.

## Pendiente y riesgos
- Falta probar en iPhone (teclado y gesto de volver).
- Si un día se permiten listas compartidas, revisar privacidad con Candado.
