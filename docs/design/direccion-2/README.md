# Dirección 2 · materiales

Material de apoyo de `docs/design/13-DIRECCION-2-IMAGEN-SONIDO-MOVIMIENTO.md` y de `docs/auditoria/AUDITORIA-2026-12-06.md` (06-12-2026). Todo es referencia: nada de aquí entra en la app.

- `pigmento2.html`: generador de referencia de la pintura (corregido el 06-12-2026: `k` sin el factor 1,35, sin deriva de 90 s, trueno sin polilínea; las láminas `pigmento2-*` son anteriores a esa corrección y se regeneran en T4). Abrir en un navegador; conmutador antes (motor 1.0 portado) y después (Pigmento 2), interfaz y velo, movimiento, Marea, hora y nivel. Parámetros: `?scene=<id>&mode=<before|after>&hora=<h>`; `?sheet=bands` para las bandas de Mezclas.
- `coreografia.html`: las cuatro coreografías de movimiento (Play, cambio de mezcla, Noche, salir de Noche) con sus tiempos.
- `navegacion.html`: mapa de pantallas actual y maquetas de la navegación de radio uno.
- `paleta2.md`: las cinco tintas por textura con sus contrastes medidos.
- `medidas-pigmento2.json`: luminancia y saltos por fila de los renders antes y después.
- `medidas-sonido.md`: las once texturas y las tres mezclas de la casa, antes y después, en la misma métrica, con las definiciones al principio.
- `calibracion-sonoridad.csv`: trims del prototipo para −21 dB(A) al 100 %.
- `generador-prueba.txt`: vectores de referencia y prueba de flujos disjuntos del generador de 64 bits.
- `laminas/`: PNG a tamaño reducido. `pigmento2-*` (pintura antes y después, atardecer, bandas), `ui-*` (la ventana de hoy con sus dos cortes y la línea de estado encima, en `ui-ventana-tres-cortes.png`, que conserva el nombre; y las bandas de hoy), `movimiento-*` (fotogramas del nacimiento de la pintura y de la entrada a Noche), `sonido-*` (espectrogramas antes y después; `montaje-1` y `montaje-2` reúnen las once texturas).
- `audio/`: montajes antes y después en AAC, cada mitad igualada por separado a −18 LUFS sobre el fichero codificado, ver `audio/LEEME.md`.

Los renders a tamaño completo, los WAV largos, el prototipo de sonido y las capturas de la auditoría quedaron fuera del repo por tamaño.
