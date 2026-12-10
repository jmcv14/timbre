# Tarea: Guardar productos en favoritos (EJEMPLO)

> Ejemplo inventado de una tarea de nivel 2 de punta a punta, para que veas cómo queda una tarjeta real. El proyecto es una tienda en línea ficticia.

**Nivel:** 2
**Estado:** cerrada

## Conversación

> [!usuario] para recepcion · 2026-01-15 09:02 · pedido
> Quiero que la gente pueda guardar productos en favoritos y verlos después.

> [!recepcion] para analista-funcional · 2026-01-15 09:03 · pedido
> Lupa, nivel 2: favoritos. ¿Me armas requisitos y criterios? Tarjeta lista.

> [!analista-funcional] para recepcion · 2026-01-15 09:10 · pregunta
> Falta algo: ¿un invitado puede guardar favoritos o solo con cuenta?

> [!recepcion] para usuario · 2026-01-15 09:11 · pregunta
> Jefe, ¿favoritos solo con cuenta, o también invitados (se pierden al cambiar de celular)?

> [!usuario] para recepcion · 2026-01-15 09:15 · aprobado
> Solo con cuenta. Y máximo 200 por persona.

> [!analista-funcional] para todos · 2026-01-15 09:20 · propuesta
> Requisitos listos (R1 a R5). Participan Pincelina, Tuerca, Baúl, Pixelito y Bichito.

> [!ux-ui] para frontend · 2026-01-15 09:31 · propuesta
> Corazón arriba a la derecha de la ficha y pestaña «Favoritos» en el perfil. Estados en Planes.

> [!backend] para bbdd · 2026-01-15 09:35 · propuesta
> ¿Tabla Favorites con índice único (UserId, ProductId)?

> [!bbdd] para backend · 2026-01-15 09:38 · aprobado
> De una. Borrado en cascada si se borra el producto. Migración en Planes.

> [!seguridad] para backend · 2026-01-15 09:44 · objecion
> Ojo: el endpoint de listar debe filtrar por el usuario del token, nunca por parámetro.

> [!backend] para seguridad · 2026-01-15 09:46 · aprobado
> Corregido en el plan: sale del token.

> [!frontend] para qa · 2026-01-15 11:20 · hecho
> Corazón y pestaña listos, con skeleton y estado vacío. Probado en Android.

> [!qa] para recepcion · 2026-01-15 12:05 · hecho
> Criterios en verde. iOS: teclado y gesto de volver bien. Límite de 200 probado.

> [!recepcion] para usuario · 2026-01-15 12:10 · hecho
> Jefe, favoritos listo: solo con cuenta, máximo 200. Resumen abajo.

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

## Planes

- **Pincelina (UX):** corazón vacío o lleno arriba a la derecha de la ficha. Pestaña con skeleton, estado vacío («Aún no tienes favoritos») y error con «Reintentar».
- **Baúl (BD):** tabla `Favorites(UserId, ProductId, CreatedAt)`, índice único `(UserId, ProductId)`, cascada al borrar el producto.
- **Tuerca (API):** `POST/DELETE /api/favorites/{productId}` y `GET /api/favorites`. El usuario sale del token. 409 al pasar de 200.
- **Pixelito (app):** corazón con actualización optimista y reversión si falla; pestaña en el perfil.

## Hecho

- Migración `AddFavorites`, endpoints con pruebas, corazón en la ficha y pestaña en el perfil.
- Pruebas de Bichito: 14 nuevas, todas en verde.

## Para las notas
- `docs/mapa/ficha-del-producto.md`: el corazón vive en `ProductHeader.tsx`, con actualización optimista.
- `docs/mapa/perfil.md`: nueva pestaña «Favoritos».
- `notas/decisiones.md`: favoritos solo con cuenta, máximo 200.

## Pendiente y riesgos
- Si un día se permiten listas compartidas, revisar privacidad con Candado.
