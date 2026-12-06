# 13 · Dirección 2: imagen, sonido y movimiento

Fecha: 06-12-2026. Para el dueño del producto. Estado: dirección propuesta con maquetas, renders, prototipo de sonido y medidas; sin código de la app tocado. Parte de `03-DIRECCION-DE-DISENO-2026-11-16.md` (Grafito), `12-EXPLORACION-COLOR-2026-11-19.md` y `color/lenguaje-pictorico.md` (Pigmento), y de la auditoría `docs/auditoria/AUDITORIA-2026-12-06.md`, cuyos identificadores A-nn se citan aquí. Materiales en `docs/design/direccion-2/`: el generador de pintura `pigmento2.html`, la coreografía `coreografia.html`, las maquetas de navegación `navegacion.html`, las láminas en `laminas/`, los audios antes y después en `audio/` y las medidas (`paleta2.md`, `medidas-sonido.md`, `medidas-pigmento2.json`, `calibracion-sonoridad.csv`, `generador-prueba.txt`).

Convenciones: medidas en pt para iPhone de 402 × 874 (3x); "hz" es la cota del Horizonte (292 pt en la página de día); Y es luminancia relativa; dB(A) es sonoridad ponderada; "antes" es `main e9ae182` y "después" es el prototipo o el render de referencia. Sin nombres de pintores, obras, museos ni movimientos en este documento, en los generadores ni en los ficheros, por la razón que da `color/propiedad-intelectual.md`.

## 0. Resumen para decidir en cinco minutos

1. La app de hoy es coherente y fría. Lo que el dueño pide (bonito, elegante, abstracto, de descanso, con contraste e impacto, fluido) no se consigue añadiendo color ni efectos: se consigue poniendo **una luz en un sitio y vacío alrededor**, en la pintura, en el sonido y en el movimiento. Es la misma idea tres veces.
2. **Imagen.** La pintura actual es textura (miles de listones iguales por un rectángulo con tres cortes). Pigmento 2 pinta una masa de luz posada sobre el Horizonte, sombra de pigmento en el resto, aire entre las dos, una familia visual por mezcla. Renders medidos: pico Y 0,16 a 0,22 bajo el tope 0,28, salto máximo entre filas 0,2 a 6,8 (antes 29). Lámina `laminas/pigmento2-antes-despues.png`.
3. **Sonido.** Lo que suena mecánico son los senos de periodo fijo, no el ruido. Un modulador lento estocástico común, texturas estéreo con graves compartidos y eventos situados, sonoridad igualada y un generador de 64 bits dan un motor que respira sin repetirse. Medido en prototipo: ningún pico de autocorrelación en 300 s en las once texturas, correlación bajo 200 Hz de 0 a 0,65-0,98, dispersión de sonoridad de 11 a 1,8 dB(A). Audios en `audio/`.
4. **Movimiento.** Nada cambia de posición; lo que cambia es el **orden**: cada toque produce una cosa primero y las demás la siguen con desfase. La pintura nace cuando existe el raster, Noche se apaga en tres fases, la hoja de Mezclas baja sola, el Disco no viaja nunca, la Marea respira en toda la ventana.
5. **Navegación.** Radio uno: todo a un toque de la página y de vuelta a la página; toda salida es una palabra visible; ninguna hoja abre otra salvo Pro. Responde a las cinco quejas del 25-11 sin iconos ni chevrones.
6. **Plan en seis tandas** (T0 a T5, §7). T0 cierra el envío. **T1 es la que más cambia la percepción con menos riesgo**: una semana de máquina, sin tocar la estructura del motor ni el lenguaje pictórico, y el dueño ve un vídeo y oye un WAV al final. T2 es el sonido; T3 el movimiento y las hojas; T4 Pigmento 2 entero; T5 las texturas restantes, el arco de la noche y el bus de timbre.
7. Lo que no cambia: la noche negra, un solo acento, de noche no se vende, nada de paisaje ni figura, todo generado en el iPhone, sin nombres de artistas.

## 1. La tesis estética, en una página

**Bonito** no es decorado: es que cada pantalla tenga una sola cosa que mirar y que esa cosa esté bien puesta. Hoy la página de día tiene una lista y un hueco; la propuesta le da una luz posada sobre el Horizonte y deja el resto en sombra.

**Elegante** es la economía de Grafito llevada a sus consecuencias: negro, tres grises, una familia, un acento. No se añade ningún token, ningún icono, ninguna cápsula. Lo que se añade es orden en el tiempo (qué pasa primero) y composición en el espacio (dónde está la luz).

**Abstracto** quiere decir que la pintura no representa: un haz, una cresta, una brasa, un muro, una niebla, una grieta. La prueba de ojo de cinco segundos no debe dar "hierba", "fuego" ni "virutas". El sonido tampoco imita: una lluvia no es una grabación de lluvia, es un siseo con techo, un repiqueteo y gotas situadas que cambian con los minutos.

**Descanso** es espacio y lentitud. En la imagen: entre el 48 y el 85 % de la ventana por debajo de Y 0,01, un solo foco, nunca el centro. En el sonido: variación de 20 a 90 s, nada que el oído pueda contar; olas que llegan cuando llegan; truenos cada 20 a 75 s. En el movimiento: τ ≥ 300 ms, ≤ 3 cambios por segundo, ninguna animación infinita que no sea el sonido.

**Contraste** es sombra de verdad y una sola luz: pigmento casi negro (Y 0,003 a 0,007) frente a una masa que llega al tope permitido (Y 0,28 tras velo). En el sonido: graves al centro y detalle ancho; valles de −8 dB en el mar que no desaparecen al volumen de dormir. En la navegación: dos gramáticas de fila (la que abre lleva valor, la que se ajusta lleva línea), y nada intermedio.

**Impacto** es que la primera imagen tenga lectura. La ventana nace del negro en 2 s después del Horizonte; la hoja de Mezclas baja para que se vea cambiar la mezcla; Noche se apaga de abajo arriba y lo último que se va es el nombre.

**Fluidez** es que nada se corte. El raster no entra ya hecho; cambiar de mezcla cruza sonido y pintura en 1,5 s con potencia constante; el fundido final baja en decibelios y no en amplitud; Horizonte y línea de agua son la misma línea.

Lo que une las tres lentes es una regla de tiempo: **primero el sonido y su imagen, después las palabras, al final el color; al apagar, al revés**. Y una regla de espacio: **un foco, el resto vacío**.

## 2. Pigmento 2

### 2.1 Diagnóstico de la pintura actual

Capturas de la auditoría (`playingTwo`, `windowSeaWind`, `windowBrownFire`, `windowWall`, `zoom-mixes-bands`) y código en `SleepNoise/Design/Paint/`:

| Qué falla | Causa |
|---|---|
| Pincelada uniforme: 1.553 a 1.676 trazos por ventana en rangos estrechos (lluvia 18 a 34 pt), densidad casi plana; un tejido, no una imagen | `PaintStrokeMaker.make` (`PaintScene.swift:713-777`); `density(atY:)` (`:447-450`) cae solo en vertical y nunca bajo 0,25 |
| Sin foco ni vacío: el centro de masa de la luz es el centro geométrico de la banda en las cuatro casas | la banda de 120 pt lleva las cuatro tintas a lo ancho de toda la pantalla (`PaintRasterizer.swift`, pasada 2) |
| Paleta apagada bajo el velo: las tintas claras en el 8 al 12 % de los trazos, mezcladas al azar; mediana de Y 0,004 a 0,012 sin masas | `Pigment.Motif.weights` (`Pigment.swift:148-162`); `PaintVeil` lineal (`PaintVeil.swift:32-34`) |
| Sin profundidad: dos capas de los mismos trazos, sin plano de atmósfera; el grano es ruido de canales al 6 % que ensucia | no existe plano de veladura; `Pigment.grain` |
| Motivos que se leen como figura (A-40) | lluvia a 72° con dabs rosas; hoguera con 30 % de lenguas negras; marrón corto y grueso |
| Tres cortes horizontales (A-38) | ventana centrada en el Horizonte, reserva de 24 pt al 80 %, velo lineal |
| Nada se mueve que se vea (A-46): luminancia de la banda constante en 33,7 durante dos minutos de vídeo | los trazos vivos se eligen al azar y se reparten igual que los secos: su respiración se promedia a nada |
| Bandas de Mezclas como cuatro sellos (A-41) | `scripts/paint/PaintGenerator.swift` pinta la receta en 64 × 288 sin composición que recortar |

La pintura no es fea: es una buena textura. Una textura no descansa a nadie.

### 2.2 Seis principios

Sustituyen a los tres de `lenguaje-pictorico.md` §0 sin contradecirlos.

1. **El descanso es espacio.** Cada composición tiene un foco y un vacío. El foco está a 0,36 o a 0,64 del ancho (lo decide la semilla del día) y la luz vive en una elipse de unos 240 × 150 pt alrededor de él; el otro lado es sombra de pigmento con apenas aire. Nunca dos focos. Nunca el centro.
2. **Contraste real.** Sombra de verdad (pigmento casi negro, no gris) y una sola masa de luz que llega al tope permitido. Medido en los renders: pico Y 0,16 a 0,22 tras velo, mediana 0,004 a 0,011, entre el 48 y el 85 % de la ventana por debajo de Y 0,01; relación p95 a mediana de 3,8:1 (ventilador) a 8,7:1 (rosa y lluvia).
3. **Tres planos.** Atmósfera (veladuras anchas de alfa baja que se suman en un gradiente de pigmento con grano direccional), masa (la forma de luz del motivo, con un borde decidido y otro roto) y detalle (pocas pinceladas, grandes, solo donde hay materia). El detalle ya no es el cuadro; es el remate.
4. **Gradientes de pigmento con transiciones suaves y bordes decididos.** La suavidad sale de la suma de pinceladas de alfa 0,05 a 0,16 con perfil de huso; los bordes decididos salen de polígonos de borde roto y del salto seco entre dos tintas (la parada doble del empaste se conserva). Sigue sin haber desenfoque ni gradiente radial.
5. **Grano y materia.** Grano fino (1 px, alfa 0,045) solo dentro de la ventana; salpicadura al pie de las masas; fibras largas en el viento. La materia está donde está la luz; la sombra es lisa.
6. **Una familia visual por mezcla.** Se reconoce en un segundo y sobrevive a 64 pt: haz (lluvia), cresta (mar), brasa (hoguera), muro (marrón y pared), niebla (blanco), grieta (trueno), corriente (arroyo), barrido (ventilador), hebras (viento), bandas de lino (cabina), calor bajo (rosa).

### 2.3 Composición y geometría de la ventana

Ventana 2: de `hz − 170` a `hz + 40` (122 a 332 en la página), ancho completo. Comparada con la 1.0 (240 pt centrada en el Horizonte) sube 50 pt y baja 80 menos, porque bajo el Horizonte solo hay 28 pt hasta la primera fila. **La luz se posa sobre el Horizonte**: la masa vive entre `hz − 100` y `hz − 4`; el amarillo del Índice queda como la línea del suelo de un cuadro iluminado desde dentro y sigue siendo lo más brillante de la pantalla (Y 0,58, margen 2:1 sobre el pico pintado).

- **Disolución**: máscara vertical `destination-in`, smootherstep de 0 a 1 en los 70 pt de arriba y de 1 a 0 en los 34 de abajo. Sustituye al borde seco y a la caída de densidad. La ventana no tiene borde: tiene horizonte de aparición.
- **Foco**: `fx = 0,36 W` o `0,64 W` por semilla; `fy = hz − 50`. Un campo `1 − smootherstep(|d|)` sobre una elipse lo usan la atmósfera (clara hacia el foco), las masas (dónde hay luz) y el detalle (dónde hay materia). Mar y arroyo se espejan si el foco está a la derecha; la lluvia no (cae a la derecha, como fija el lenguaje).
- **Velo 2**: 0,30 en el Horizonte, 0,92 en el borde alto, curva cuadrática `v = c + (0,92 − c)·d²`; sin franja de reserva de 24 pt (basta el halo seco de 3 pt de `SoundLine`); 0,96 bajo la primera fila y sobre la línea de estado con rampa de 20 pt; bajo el Horizonte sube a 0,80 en 28 pt. Con atardecer, el centro sube de 0,30 a 0,65.
- **Tope de luminancia**: la capa de luz se pinta a alfa `k = min(1, 1,35 · 0,28 / (Y_luz · 0,70))`, de 0,49 (blanco, océano) a 0,86 (marrón); `k` se calcula una vez por raster y `PaintEngineTests` lo verifica como hoy.
- **Clip de la luz**: la capa viva se recorta a `y ≤ hz − 3`; lo que pasa por debajo del Horizonte es solo cuerpo y sombra.

Aceptación medible: salto máximo entre filas vecinas ≤ 8/255 fuera del Horizonte (renders: 0,2 a 6,8; antes 29 en 2 pt en el borde alto y 5 a 10 en la franja de reserva).

### 2.4 Los once motivos, un gesto cada uno

"Masa" es la forma de luz (capa viva); "cuerpo" lo que la sostiene (capa seca); "nada" lo que se deja vacío.

| Textura | Gesto | Masa | Cuerpo | Nada |
|---|---|---|---|---|
| Lluvia | Haz | 1.000 hilos a 80°, de 70 a 210 pt y 1,3 a 3 de grosor, tinta y alfa del campo de foco; luz en el 55 % de los del núcleo | veladura fría hacia el foco; hilos oscuros que se pierden hacia el vacío; salpicadura al pie | el lado del vacío: 8 hilos oscuros por cada 100 del haz |
| Rosa | Calor bajo | veladura coral de 60 pinceladas en un óvalo de 110 × 40 | veladura de 260 pinceladas, coral sobre ciruela, óvalo de 190 × 70 | todo lo demás: el rosa no tiene forma, solo temperatura |
| Marrón | Muro | ocre claro en un tramo de 260 pt del segundo y tercer estrato | cuatro estratos de 13 a 22 pt con borde roto de 2 pt y 90 veladuras horizontales de 120 a 320 pt; grano | el tercio alto |
| Hoguera | Brasa | llama clara solo en el centro de una lente de 112 × 22 pt; tres lenguas con luz en su primer tercio; nueve brasas de 1,4 a 2,8 pt | columna de calor de 5 a 7 lenguas anchas (30 a 50 pt) y translúcidas que se apagan de naranja a rojo brasa a madera; resplandor por veladura | arriba y a los lados: madera quemada y sombra |
| Océano | Una cresta | 80 listones largos siguen una línea que viene del borde, se levanta 14 pt y se deshace; espuma arriba; 16 toques de rompiente | flujo oscuro (110 veladuras de 90 a 200 pt) hacia el vacío; sombra bajo la cresta | el tercio alto; el lado del vacío |
| Trueno | Una grieta | polilínea de 7 puntos, 2,2 pt, de arriba al Horizonte, oblicua hacia el foco; una ramita | añil casi negro: 90 veladuras; el aire junto a la grieta se aclara apenas | casi todo: 85 % de la ventana bajo Y 0,01 |
| Arroyo | Una corriente | vena de luz de 5 pt dentro de una cinta de 24 pt que ondula y se afina; 14 toques al deshacerse | cinta turquesa y verde agua superpuestas; 40 listones; poza oscura | el tercio alto |
| Viento | Hebras | 3 a 5 hebras de 240 a 460 pt con luz cerca del foco; una lente tumbada de hierba seca | hebras oscuras | todo lo demás |
| Ventilador | Barrido | 4 arcos de un centro fuera de pantalla (`1,4 W`, `hz + 140`), 7 a 11 pt | 9 arcos anchos de veladura y 9 finos oscuros, mismo centro; 400 puntos de grano | fuera del abanico |
| Cabina | Tres bandas de lino | lino en el centro de cada banda | tres bandas con grano y seis bandas oscuras encima | el resto |
| Blanco | Niebla | veladura clara de 90 pinceladas y grano fino en un óvalo de 110 × 42 | veladura de 320 pinceladas y 5.000 puntos de grano en un óvalo de 175 × 66 | todo lo demás: la niebla está en un sitio |

Mezclas de la casa: "Rosa y lluvia" = calor bajo + haz; "Mar y viento" = cresta + hebras oscuras; "Marrón y hoguera" = muro oscurecido + brasa; "Pared" = muro con tramo iluminado + lluvia en modo velo (sin haz: cuando la lluvia no manda pinta 170 hilos oscuros) + hebras oscuras. Los pares prohibidos de `PaintComposition.isMuted` se conservan y se añade "lluvia no dominante = velo".

### 2.5 Paleta 2

Cinco tintas por textura: luz, media, base, oscura, **sombra** (nueva: pigmento casi negro para que la oscuridad de la pintura tenga color y no sea el negro de la página). Luz, media y base vienen de la paleta 1 con la saturación de la luz un punto arriba; oscura se oscurece un paso. Contrastes medidos (`paleta2.md`):

| Textura | luz | media | base | oscura | sombra | luz:sombra | k |
|---|---|---|---|---|---|---|---|
| Blanco | `#EDE9DF` | `#B9C4CE` | `#6E7B88` | `#2C333B` | `#0C0E11` | 15,9:1 | 0,49 |
| Rosa | `#F6D6BC` | `#E9A392` | `#B86F7E` | `#5A3544` | `#150C10` | 14,0:1 | 0,56 |
| Marrón | `#E0AC6C` | `#B47A46` | `#7A4C2C` | `#3A2416` | `#110A06` | 9,6:1 | 0,86 |
| Lluvia | `#C8DAE4` | `#86ADCC` | `#456685` | `#22384A` | `#0A1119` | 13,2:1 | 0,59 |
| Ventilador | `#DEE2E6` | `#B5BCC6` | `#76818E` | `#3A414A` | `#0F1114` | 14,5:1 | 0,53 |
| Océano | `#D6EEE7` | `#45B3B8` | `#1C6F88` | `#0B3A50` | `#04141D` | 15,4:1 | 0,49 |
| Trueno | `#D2CCEE` | `#8F80BA` | `#5D4F80` | `#2D2740` | `#0D0B14` | 12,7:1 | 0,63 |
| Hoguera | `#FFC076` | `#F5902A` | `#D2452A` | `#4E2412` | `#170A04` | 12,1:1 | 0,66 |
| Arroyo | `#C7E8CF` | `#62B58E` | `#2C7756` | `#163A2C` | `#060F0B` | 14,7:1 | 0,54 |
| Viento | `#EDE5C9` | `#CBC3A8` | `#8C9C78` | `#4C5644` | `#121410` | 14,7:1 | 0,51 |
| Cabina | `#DBD4CC` | `#BBAB9F` | `#857A92` | `#443F4D` | `#110F13` | 13,0:1 | 0,60 |

`k` es el alfa máximo de la luz bajo el velo del 30 %; con él la Y velada queda en 0,280 por construcción. La llama clara de la hoguera se mantiene a 36° de matiz, lejos de los 47° del Índice. Ninguna tinta pasa a texto. En Aumentar contraste las luces se sustituyen por las medias y el tope baja a 0,14, como hoy.

### 2.6 Escala, hora y movimiento de la pintura

- **Banda de 64 pt (Mezclas).** No se pinta una receta aparte: se pinta la ventana entera fuera de pantalla con la semilla del día y se recorta una rendija de 64 × 72 pt alrededor del foco (`x = fx − 32`, `y = hz − 84`), con velo del 30 % y un fundido de 20 pt hacia el color de la hoja por la derecha (`laminas/pigmento2-bandas-mezclas.png`). Las cuatro bandas pasan de cuatro paisajes a cuatro recortes de la misma luz, y el canal de 8 pt entre filas las separa sin romperlas. El generador de compilación produce los PNG a 2x y 3x como hoy.
- **Ventana de 210 pt (página de día).** Con AX1+ baja a 120 pt y el foco se queda donde está: la masa se recorta por arriba, no se escala.
- **La hora.** `dusk = clamp((hora − 19) / 2, 0, 1)` con el reloj que ya redibuja la página a las 21:00. De 19:00 a 21:00 las tintas luz y media se mezclan hacia la oscura en `0,55 · dusk`, la luz de la masa baja a `k · (1 − 0,6 · dusk)` y el centro del velo sube de 0,30 a 0,65: la pintura se vuelve brasa. A las 21:00, nada, como hoy. Lámina `laminas/pigmento2-atardecer.png`.
- **Página entera de día (posible 1.2):** la misma composición con la atmósfera creciendo y la masa igual; no hace falta otro lenguaje, hace falta decidir si se quiere.

| Qué se mueve | Parámetro | Rango | Velocidad | Límite | Reducir movimiento |
|---|---|---|---|---|---|
| Respiración de la masa | opacidad de la capa viva | `0,55 k` a `1,0 k` | sigue el RMS maestro con τ 1,5 s | ≤ 0,15 del rango por segundo; nunca bajo 0,55 k mientras suena | fija en `0,78 k` |
| Deriva de la atmósfera | opacidad de la atmósfera B sobre la A (misma semilla, fase de ruido distinta) | 0 a 1 | `(1 − cos(2π t / 90)) / 2` | derivada ≤ 0,035 por segundo; ningún píxel cambia más de 0,004 de Y por fotograma | apagada |
| Marea | desplazamiento de las cuatro capas | ±6 pt | la curva del agua | ya es lenta | apagada |
| Nacimiento | opacidad global | 0 a 1 | 2 s desde que existe el raster | | 0,25 s |
| Secado (pausa) | opacidad global | 1 a 0,6 | 3 s, ease-out; la deriva se detiene | | 0,25 s |
| Atardecer | `dusk` | 0 a 1 en dos horas | continuo | | igual |
| Fundido final | opacidad global | 1 a 0 | 2 s; la vista pasa a nil | | 0,25 s |

Lo que no se mueve nunca: matiz, posición de las masas, número de trazos, foco, grieta del trueno, escala. La deriva es por fundido cruzado y no por desplazamiento porque desplazar un raster rompe "nada cambia de posición" y se ve como un vídeo. La pintura escucha solo el RMS maestro y la Marea; el nivel por capa va en la línea de nivel de cada fila, no aquí.

### 2.7 Renders de referencia y medidas

`laminas/pigmento2-antes-despues.png`: cuatro filas (antes y después de las cuatro casas; antes y después de blanco, trueno, arroyo y ventilador). Medido sobre la ventana de 152 a 332 pt sin la línea del Horizonte (`medidas-pigmento2.json`):

| Escena | antes: pico Y · mediana · % sombra · salto máx. | después |
|---|---|---|
| Rosa y lluvia | 0,173 · 0,0035 · 69 % · 5,1 | 0,218 · 0,0054 · 64 % · 1,3 |
| Mar y viento | 0,218 · 0,0116 · 46 % · 8,5 | 0,171 · 0,0074 · 58 % · 4,7 |
| Marrón y hoguera | 0,166 · 0,0109 · 48 % · 9,6 | 0,218 · 0,0092 · 54 % · 5,3 |
| Pared | 0,190 · 0,0055 · 58 % · 7,3 | 0,155 · 0,0073 · 57 % · 6,8 |
| Blanco | 0,198 · 0,0047 · 65 % · 6,3 | 0,167 · 0,0108 · 48 % · 0,8 |
| Trueno | 0,136 · 0,0033 · 71 % · 2,8 | 0,197 · 0,0038 · 85 % · 0,2 |
| Arroyo | 0,189 · 0,0068 · 55 % · 5,9 | 0,198 · 0,0046 · 70 % · 5,2 |
| Ventilador | 0,177 · 0,0015 · 87 % · 5,3 | 0,183 · 0,0058 · 66 % · 0,3 |

Lectura honesta: la luminancia media queda entre 0,006 y 0,029 en los dos casos (la batería no empeora por la pintura en sí). Lo que cambia no es cuánta luz hay sino dónde está: en una masa con un pico más alto sobre una sombra con color, y sin cortes. Abierto: la brasa de la hoguera aún se lee como fuego en una mirada rápida (menos que antes, no cero; la alternativa es suprimir la lente y dejar solo la columna de calor con un solo trazo claro de 20 pt); la niebla del blanco y las bandas de lino de la cabina necesitan la prueba de cinco segundos en un iPhone real; la atmósfera a 1,5x puede enseñar grano; dos capas de atmósfera fundiéndose durante una hora hay que medirlas en batería; con la ventana 2 la pleamar de la Marea queda dentro de la pintura y la reserva que viaja con el agua debe subir al 0,85.

## 3. El sonido con vida

### 3.1 La idea

Lo que hace sonar mecánico al motor actual no es el ruido, son los senos. Siete texturas modulan su nivel o su filtro con `sinf` de periodo fijo (lluvia 22 s, arroyo 14 s, hoguera 3,2 y 7,7 s, océano 13 y 21 s, viento 7,7 y 20 s, ventilador 4,3 y 9 s, cabina 1 y 25 s) y las envolventes de 10 minutos tienen autocorrelaciones de 0,72 a 0,93 en esos periodos. El oído lo aprende en dos ciclos y después lo espera. Lo segundo es el campo: todo mide correlación L/R 0, también bajo 200 Hz, y cada gota, chasquido o burbuja nace al 100 % en un oído. Lo tercero es que a igual posición del control hay 11 dB(A) de diferencia entre texturas.

La propuesta tiene cuatro bloques comunes, todos structs de `Float` y enteros, coeficientes `expf` en `prepare()`, nada trascendente por muestra (regla §4.6 cumplida mejor que hoy):

- **`SlowDrift`**, modulador lento estocástico: un paseo aleatorio filtrado por un polo (τ de 5 a 90 s según textura), acotado con `u = x / sqrt(1 + x²)`, actualizado cada 64 muestras e interpolado linealmente entre bloques; estacionario, sin periodo, espectro 1/f² por encima de 1/τ; compartido entre canales el gesto queda centrado. Una "turbulencia" es el mismo struct con τ de 0,3 a 2 s y poca profundidad.
- **`AsymFollower`**, seguidor con ataque y caída distintos: la ráfaga que sube en 1,5 s y cae en 6; la ola que sube en 3 y se retira en 5; el brillo del trueno.
- **`BassShare`**, graves al centro: por debajo de 110 a 150 Hz una sola fuente (o la media con potencia conservada); por encima, dos flujos independientes.
- **`EventVoice`**, una gota, un chasquido o una burbuja renderizados una vez, con dos resonancias, ataque, glissando opcional y posición por `cos`/`sin` elegidos al dispararse; sonoridad con exponente (2 normal, 3 cola pesada) y probabilidad de evento raro (más grave, más largo).
- Y dos auxiliares: **`Rotor`** (seno por rotación compleja, cuatro multiplicaciones, para zumbidos y parciales) y **`Tilt`** (inclinación ±6 dB alrededor de 1 kHz para el bus de timbre, N-04).

Cambio estructural único: cada textura pasa a ser **estéreo** (`next(ctx) -> Stereo`); `RenderState` deja de tener `left` y `right`. Va primero (T2) y con el único escritor de `SleepNoise/Audio/`.

### 3.2 Textura por textura, con las medidas

Columna "antes / después" en dB(A) al 100 %, centroide, correlación bajo 200 Hz y autocorrelación de la envolvente larga (`medidas-sonido.md`). Láminas en `laminas/sonido-montaje-1.png` y `-2.png` (espectrogramas de 20 s antes y después de las once) y `laminas/sonido-{rain,ocean,thunder,campfire}.png` a tamaño grande.

| Textura | Qué cambia | dB(A) | Centroide Hz | Corr < 200 Hz | Autocorr. envolvente |
|---|---|---|---|---|---|
| Blanco | estante suave: la mitad de lo que hay sobre 6,5 kHz se va; deriva ±0,5 dB τ 60 s; trim −2,4 | −17,5 / −20,9 | 11.997 / 10.384 | 0,02 / 0 | ninguna / ninguna (decorr. 52 s) |
| Rosa | graves compartidos bajo 120 Hz al 60 %; deriva ±0,6 dB τ 45 s; trim −2,1 | −18,6 / −21,0 | 2.757 / 2.264 | 0,00 / 0,69 | ninguna / ninguna |
| Marrón | paso alto de un polo a 28 Hz tras el integrador; graves compartidos al 85 %; trim +3,8 limitado por pico | −27,4 / −23,7 | 176 / 208 | 0,01 / 0,70 | ninguna / ninguna |
| Lluvia | paso alto 1,3 kHz y techo de dos polos a 6,5 kHz; repiqueteo 400-1500 Hz con deriva propia; cuerpo < 500 Hz compartido; seis gotas situadas Q 2,3 con golpe 300-900 Hz y gota gorda al 1,2 %; intensidad τ 50 s ±2,5 dB más turbulencia τ 1,5 s | −21,0 / −20,4 | 12.153 / 4.156 | 0,00 / 0,99 | 0,91 a 22,3 s / ninguna (27 s) |
| Ventilador | par desafinado 58 y 58,3 Hz más 116 Hz por `Rotor` con nivel en deriva τ 8 s; cutoff del cuerpo en deriva τ 20 s; flutter 21 Hz al 3,5 % con jitter; aire 4-12 kHz a −19 dB; trim −5,0 | −16,3 / −21,1 | 1.098 / 1.102 | 0,30 / 0,74 | 0,72 a 9 s / ninguna (24 s) |
| Océano | planificador de olas (gamma de media 12 s, altura 0,55-1, subida 2,5-4,5 s, retirada 4-7 s); suelo del rumor 0,4; espuma que rompe clara (5,4 kHz) y se retira oscura (1,4 kHz); lado alterno con 150 ms de retraso; rumor compartido; estado del mar τ 90 s; mismo `blend` con la Marea | −21,7 / −21,8 | 3.206 / 432 | 0,03 / 0,90 | 0,86 a 40 s / ninguna |
| Trueno | huecos 20 a 75 s (×2 con la noche asentada); retumbo de 3 a 4 sub-rollos repartidos en 0-4 s; paso bajo de 220 a 60 Hz durante el rollo; cuerpo 150-400 Hz; cama de lluvia con techo 5 kHz; distancia de la tormenta por noche | −25,3 / −26,0 | 9.390 / 1.301 | 0,04 / 0,97 | ninguna / ninguna |
| Hoguera | parpadeo por tres derivas (τ 3 s ±3 dB, llamarada τ 25 s, turbulencia τ 0,4 s); llama compartida bajo 280 Hz; cama de brasas 1,8-6 kHz a −30 dB; 2,2 chasquidos/s situados con cola pesada y estallido raro | −23,1 / −20,0 | 479 / 537 | −0,01 / 0,91 | 0,87 a 22,6 s / ninguna (22 s) |
| Arroyo | tres bandas de flujo (750, 1.600 y 4.000 Hz) con cutoffs en derivas independientes; gorgoteo compartido bajo 320 Hz; burbujas situadas con glissando de media octava ascendente; chapoteo cada 8 s; trim −7,1 | −21,0 / −20,6 | 2.099 / 4.238 | −0,01 / 0,88 | 0,93 a 14,4 s / ninguna (29 s) |
| Viento | ráfaga por `AsymFollower` (1,5 s arriba, 6 s abajo) de una deriva τ 15 s más turbulencia τ 0,6 s; un solo cuerpo cuyo cutoff y nivel suben juntos; aire 3-9 kHz proporcional a ráfaga²; silbido raro y suave | −20,1 / −21,7 | 933 / 642 | −0,01 / 0,65 | 0,87 a 39 s / ninguna (84 s) |
| Cabina | rumor con cutoff y nivel en derivas de 70 y 90 s; siseo de ventilación 1-8 kHz a −20 dB; parciales por `Rotor` con desafinación ±0,4 % y batido en deriva; sin pulso de 1,05 Hz; trim +3,1 | −24,0 / −21,2 | 276 / 388 | 0,07 / 0,72 | 0,34 a 50 s / ninguna (16 s) |

Mezclas de la casa: Rosa y lluvia −25,3 / −24,4 dB(A), correlación bajo 200 Hz −0,02 / 0,81; Marrón y hoguera −31,5 / −27,7, 0,01 / 0,80; Mar y viento −27,7 / −28,5, LRA 11,6 / 7,1, 0,00 / 0,89. Muestras a escala completa: cero en todo. Las recetas de `HouseMix.swift:30-44` se reajustan una vez a −25 ±1 dB(A).

### 3.3 Para escuchar

En `docs/design/direccion-2/audio/` (AAC, cada pieza igualada a −18 LUFS integrados antes de unirla, para comparar carácter y no volumen; 1,5 s de fundido entre las dos partes):

- `casa-rosa-y-lluvia-antes-despues-60s.m4a` y `casa-marron-y-hoguera-antes-despues-60s.m4a`: 30 s de hoy, 30 s de la propuesta. Son las dos que más dicen.
- `textura-rain-antes-despues.m4a`, `textura-ocean-…`, `textura-thunder-…` (en el "después" los huecos están comprimidos ×0,25 para que quepan dos rollos en 20 s), `textura-campfire-…`, `textura-brook-…`, `textura-wind-…`: 20 s y 20 s por textura al 100 %.
- `cambio-de-mezcla-20ms-luego-1500ms.m4a`: el relevo de Rosa y lluvia a Marrón y hoguera con el suavizado de hoy (20 ms, un corte) y con el fundido cruzado de 1,5 s propuesto.

Qué oír: en la lluvia, que el siseo deja de picar y aparece un cuerpo; en el mar, olas que llegan cuando llegan y se retiran oscuras; en la hoguera, que la sartén se convierte en brasa; en el trueno, que está lejos. Y en todos, que a los 20 s nada se ha repetido.

### 3.4 El conjunto

- **Sonoridad (A-26).** Objetivo −21 dB(A) ±1,5 al 100 % con pico ≤ −1 dBFS, medido sobre 12 s con la envolvente en 1. dB(A) y no LUFS porque al volumen al que se duerme la curva A describe mejor lo que se oye. El test `DSPGeneratorTests.swift:79-82` pasa de una ventana de 9 dB a ±1,5 dB(A) (tres biquads). Marrón (−23,7) y trueno (−26,0) quedan limitados por pico y se dice.
- **Estéreo (A-24).** Graves compartidos, detalle ancho, eventos situados.
- **Fundido final (A-28).** `FadeShape.decibel`: recta en dB de 0 a −50 y a cero en el último 2 %, para "Hasta dormirme" y Madrugada; arranque y pausa se quedan.
- **Ley de los controles (A-34).** En dB fuera del hilo de audio: `gain = valor²` o `10^((valor − 1)·2)` en `effectiveMaster` y `currentGains()`; las mezclas guardadas se remapean una vez.
- **Fundido cruzado (A-31).** Un `SampleRamp` por capa con forma de potencia constante y `gainRampSamples` en `EngineCommand`: 20 ms para el dedo, 1,5 s para cargar una mezcla y para Madrugada. El salto entre ventanas de 50 ms baja de 6,3 a 4,1 dB y el cambio de carácter se reparte en 1,5 s (`laminas/sonido-fundido-marea.png`).
- **Bus de timbre (N-04).** `Tilt` por canal antes de `softClip`, parámetro `tilt` (−1 a 1) suavizado con τ 0,3 s. Medido sobre Rosa y lluvia: a −0,7 el centroide baja de 3,7 a 1,6 kHz y a +0,7 sube a 5,5 kHz (`laminas/sonido-arco-timbre.png`, tiras 3 y 4). Lleva compensación de nivel fija (−2,5 dB · |t| en el lado claro, +1 dB · |t| en el oscuro) para que mover el timbre no sea subir el volumen.
- **Arco de la noche (N-06).** Dos campos POD, `settle` (0 al empezar, 1 asentada) y `eventDensity` (1 a 0,5), suavizados con τ de 60 s y movidos por `SleepTimerController` durante los primeros 45 min de "Hasta dormirme" y durante el Manto. Con `settle = 1`: lluvia −3 dB de siseo y −30 % de gotas (medido: −20,4 → −22,5 dB(A), centroide 4.156 → 3.348 Hz); hoguera chasquidos a la mitad; océano media de ola de 12 a 16 s y espuma más oscura; trueno huecos ×2; viento −60 % de turbulencia.
- **Marea (A-37).** Curva asimétrica: inhalar 0,36 del ciclo, cima suspendida 0,04, exhalar 0,50 con coseno alzado elevado a 1,6 (suelta deprisa y se apaga despacio), reposo 0,10; el Descenso arranca con peso 0,6 y sube a 1 en el primer minuto; la retirada mueve primero `bedDepth` de 0,4 a 0,2 y después `weight`. Con el océano por olas la ola natural ya no compite con la guiada (7 dB en vez de 10) y la retirada se nota.
- **Generador (A-27).** `xoshiro256**` (cuatro `UInt64`, periodo 2^256 − 1) con `jump()` de 2^128 por textura y canal y sal de 64 bits por arranque elegida en el hilo principal junto al calendario del trueno. Comprobado: vectores de referencia para el estado {1, 2, 3, 4} y 24 flujos de dos millones de salidas sin una palabra común (`generador-prueba.txt`). Con eso la ficha puede decir: "No hay archivo ni bucle: el sonido se calcula muestra a muestra y cada textura y cada canal leen un tramo propio de un generador que no vuelve sobre sí". Prueba perceptiva en CI: la autocorrelación de la envolvente de 300 s de cada textura sin picos ≥ 0,3 tras el tiempo de decorrelación; hoy la pasan las once en el prototipo.

CPU: seis capas al tope quedan en unas 250 ns por muestra estéreo (lo mismo que hoy, 242) sin ningún `sinf` por muestra; ventilador 22 ns (antes 64,8), cabina 26 (antes 54), océano 21 (antes 88,8 con Marea).

### 3.5 Riesgos para el hilo de audio

1. Los arrays del prototipo (`[EventVoice]`, `[SubRoll]`) son campos fijos en el repo (`drop0…drop5`, `roll0…roll3`), como hoy. Ninguna textura lleva `Array`.
2. `SlowDrift` hace un `powf` cada 64 muestras; para la letra de la regla 6 se sustituye por `1 + k·u + k²·u²/2` (error < 0,1 % para ±3 dB) y el coeficiente del polo por una tabla de 17 puntos en `prepare()`.
3. `AsymFollower.prepare` al disparar una ola usa `expf` (una ola cada 12 s); si se quiere cero, tabla de ocho valores.
4. Los `static var` del prototipo (trim, distancia) son constantes por textura en el repo; `distance` viaja como `thunderSchedule`.
5. Los tests de `RenderState` que comparan canales se reescriben; "los canales retumban a la vez" se cumple por construcción.
6. Campos nuevos en `EngineCommand` (`tilt`, `settle`, `eventDensity`, `gainRampSamples`): regla 4.9, los cuatro sitios y el test de desgarro, en un solo PR.
7. Hoguera, trueno y océano se apoyan en `softClip` (0,3 a 2,8 % de las muestras sobre la rodilla); el test de "sin saturación" comprueba muestras a escala completa (cero), no la rodilla.

## 4. El lenguaje de movimiento

### 4.1 Principio

El de Grafito: tres causas (sonido, fundido, dedo), nada cambia de posición. Se añade una regla de orden, porque lo que hoy falla no es la duración sino la simultaneidad: **cada toque produce una sola cosa primero, y las demás la siguen con desfase.** El orden es siempre el mismo: primero el sonido y su imagen (Horizonte, pintura), después las palabras, por último el color. Al apagar, al revés: primero el color, después las palabras, al final la imagen del sonido, que es lo último que se va porque es lo último que deja de sonar.

Lo que ya está bien y no se toca: el arrastre de nivel (150 ms al posarse, 250 al soltar), el Horizonte que nace de la hairline con la ganancia en 800 ms, la pausa (ventana y Horizonte en 2,4 s), la línea de agua (continua, mediana de 2 px por fotograma).

### 4.2 Tabla de curvas

Sin springs, sin bounce, nada finito por encima de 2 s.

| Tipo | Duración | Curva | Para qué |
|---|---|---|---|
| Control | 200 ms | easeInOut | glifo del Disco, interruptores, presión de fila |
| Contenido | 250 ms | easeInOut | palabra de estado, valor, nombre, filas que cambian |
| Dedo abajo / arriba | 150 / 250 ms | easeInOut | línea de nivel a 3 pt e Índice; vuelta |
| Nacer | 800 ms | easeOut | Horizonte, sublíneas, línea de agua: todo lo que sigue a la ganancia |
| Pintura nace / se seca / vuelve | 2.000 / 1.500 / 800 ms | easeInOut | opacidad de la ventana, desde que el raster existe |
| Apagar | 600 ms | easeIn | el color se va (Índice a texto, pintura a 0) |
| Fase | 2.000 ms en total | secuencia de easeIn y easeOut | página a Noche y vuelta, en tres fases |
| Cruce de mezcla | 1.500 ms | seno y coseno (potencia constante) | ganancias viejas a nuevas; pintura vieja a nueva |
| Pulsación larga | 600 ms | lineal | contenido de Noche de 1 a 0,4 de opacidad bajo el dedo |
| Reducir movimiento | 250 ms por paso, sin solapes | easeInOut | toda secuencia; el Horizonte a 4 Hz y la pintura quieta, como hoy |

### 4.3 Coreografías

Maqueta navegable con las cuatro escenas y sus tiempos: `coreografia.html`.

**Play** (t = 0 en el Disco). 0 → 200 el glifo; 0 → 800 el Horizonte nace de la hairline con la ganancia y toma el Índice; desde que existe el raster, 2.000 ms de nacimiento de la pintura (si el raster tarda 300 ms, la ventana empieza a los 300 ms; lo que no puede pasar es que entre ya hecha); 400 → 650 la palabra de estado cambia a "Sonando · se funde a las …": las palabras confirman, no anuncian. Las filas no cambian nada en Play. **Pausa**: el orden inverso; 0 → 200 glifo; 0 → 1.500 el Horizonte baja a hairline y la pintura se seca a 0,6; 300 → 550 "En pausa".

**Cambio de mezcla** (t = 0 en una fila de Mezclas). 0 → 200 la palabra "sonando" pasa de la fila vieja a la nueva; 300 → 750 la hoja baja sola (quien elige una mezcla quiere oírla y verla; comparar cuesta un toque); 0 → 1.500 el sonido cruza de las ganancias viejas a las nuevas con potencia constante, capa por capa, sin pasar por silencio; 0 → 1.500 la pintura cruza igual, el raster viejo baja de su opacidad a 0 y el nuevo sube de 0 a la suya, en el mismo reloj que el sonido; 750 → 1.000, con la hoja ya abajo, el nombre y las filas cambian de contenido en 250 ms. El Horizonte no se apaga: la mezcla sigue sonando. Mismo guion para los Atajos sin los dos primeros pasos.

**Entrada a Noche** (t = 0 en "Noche"). Tres fases en 2 s, solapadas pero ordenadas. El Horizonte está en el mismo sitio en la página y en Noche: es el único elemento que no se va, solo cambia de tinta, y por eso la transición se lee como la misma habitación con la luz apagada. Fase 1, el color se apaga (0 → 600, easeIn): el Horizonte pasa de Índice a `texto-noche` y a 2 pt fijos; la pintura baja a 0; el halo desaparece. Fase 2, la página se apaga (300 → 1.300, easeIn, escalón de 100 ms): la barra, las filas de abajo, las filas de nivel, la cabecera, cada una en 700 ms, de abajo arriba: lo último que se apaga es el nombre de la mezcla; la barra de estado del sistema se oculta con la barra. Fase 3, la noche emerge (1.100 → 2.000, easeOut, escalón de 150 ms): la hora primero, después "Se funde a las …", la pista, "+15 min" y "Volver" al final. Entre la fase 2 y la 3 hay 200 ms de pantalla casi negra con solo el Horizonte: ese hueco es el apagado. De Noche a Madrugada: negro sobre negro, solo contenido, 250 ms, como hoy.

**Salir de Noche.** Dos caminos visibles. La pulsación (600 ms, se conserva): mientras el dedo está quieto, todo lo que Noche escribe baja de 1 a 0,4 de opacidad linealmente; si el dedo se mueve o se levanta antes, vuelve a 1 en 200 ms y no pasa nada (un toque pausa o reanuda, como hoy); al cumplirse queda a 0,4 y al levantar, la secuencia de la entrada al revés: la noche se va (0 → 500), la página vuelve de arriba abajo (300 → 1.500, 800 ms cada parte), el color llega el último (Índice 1.000 → 1.800, pintura 1.000 → 3.000 si es de día). Sin háptica: de noche no vibra, y la atenuación es la confirmación. Y la palabra "Volver" abajo, en tinta secundaria de noche, siempre visible, del tamaño de "+15 min": la alternativa sin gesto para todo el mundo, no solo para VoiceOver. En la página nocturna, la palabra "Día" en la línea de la cabecera; el toque en el nombre se conserva.

**Arrastre de nivel.** Tal cual, con dos ajustes: el título no cambia a "Esta noche" hasta que el dedo se levanta; la pintura no vuelve a rasterizar hasta 350 ms después de soltar (`PaintStore.settle` ya espera; basta con no contar mientras `isDragging`).

**Marea.** La línea de agua sigue leyendo la `BreathCurve` del motor. Lo que se añade respira en opacidad, nunca en posición: la capa viva de la pintura sigue la respiración en vez del RMS mientras la guía está activa (0,45 en bajamar, 0,85 en pleamar, con el mismo seguidor acotado); el halo seco del Horizonte y de la línea de agua pasa de 3 a 5 pt en la pleamar (es grosor, está permitido); el relevo Horizonte → línea de agua deja de ser un cruce de dos líneas y es una sola línea que cambia de modo; "inhala / exhala" solo las tres primeras respiraciones, como hoy.

**Hojas.** Suben hasta el borde de la barra, nunca más: un detent propio igual a la altura disponible menos `PageBar.height` y el área segura; con interacción de fondo hasta ese detent, la barra de la página sigue debajo, visible y tocable, y es la única barra; Mezclas y Capas dejan de llevar `PageBar`; el Disco no se mueve nunca. Una hoja, un movimiento: nunca bajar una para subir otra. Las hojas se despiden solas cuando ya han hecho su trabajo (Mezclas, 300 ms); Capas, Marea y Temporizador siguen bajando con el gesto. Las filas que abren una hoja lo dicen con una señal quieta (el valor a la derecha), no con movimiento.

**Arranque en frío.** La hairline y el nombre primero, lo demás 150 ms después, todo en 250 ms. El mismo orden que Play, aplicado al silencio.

### 4.4 Reducir movimiento

| Momento | Con Reducir movimiento |
|---|---|
| Play, pausa | glifo y palabra en 200 y 250 ms; Horizonte a 4 Hz con τ 1,5 s; pintura quieta a 0,65 |
| Pintura nace / cruza | 250 ms desde que existe el raster; en el cruce, sin superponer: la vieja a 0 en 250 ms y la nueva de 0 a 1 en los 250 siguientes |
| Noche entra / sale | las tres fases, 250 ms cada una, en serie: 750 ms |
| Pulsación larga | la atenuación a 0,4 se conserva (es opacidad); la vuelta en serie |
| Marea | línea a media banda, respiración en opacidad; capa viva y halo quietos |
| Hojas | del sistema |

### 4.5 Coste en SwiftUI

| Pieza | Cómo | Dónde | Coste |
|---|---|---|---|
| Pintura nace desde el raster | arrancar `paintOpacity` en `onChange(of: paintStore.raster)` y `.transition(.opacity)` en la `Image`; test en `PaintStoreTests` de que la opacidad es 0 hasta que `raster` existe | `PaintWindow.swift:85-91`, `PageView.swift:618-641` | S |
| Cruce de pintura | `PaintStore` conserva `outgoing` durante 1,5 s; `PaintWindow` dibuja dos pares con `.id(scene)` y `.transition(.opacity)`; 3,6 MB más durante el cruce | `PaintStore.swift:46-100`, `PaintWindow.swift` | M |
| Cruce de sonido | rampa por capa en `EngineCommand` (regla 4.9) | `SleepNoise/Audio/` | M |
| La hoja baja sola; filas y nombre con desfase | `Task { sleep 300 ms; dismiss() }` tras `apply`; `rows` con `.transition(.opacity)` y el `onChange(of: mixRevision)` esperando 750 ms si hay hoja | `MixesSheet.swift`, `PageView.swift:281, 536-547` | S |
| Noche en tres fases | `PhaseAnimator` (iOS 17) sobre `[.day, .colorOff, .pageOff, .night]` con `trigger: model.isBedtime`; las cuatro partes de la página leen la fase del entorno y aplican `.opacity`; dos listas de fases, una por sentido; mantener `swallowsTouches` y actualizar `NightCoverTests` | `NightCover.swift:36-82`, `PageView.swift:194-205` | M |
| Atenuación durante la pulsación | `TimelineView(.animation(paused: !holding))` que escribe `holdProgress`; el contenido lleva `.opacity(1 − 0,6 · holdProgress)`; sin dedo no hay línea de tiempo | `FullScreenControl.swift:62-90, 174-215` | S |
| Palabra "Volver" | un `NightAction` más; `goBack()` ya existe | `NightScreen.swift:224-236` | S |
| Hojas hasta la barra | `PresentationDetent.custom` con `context.maxDetentValue − PageBar.height`; `.presentationBackgroundInteraction(.enabled(upThrough:))`; quitar `PageBar` de las hojas; probar con AX5 | `SheetStyle.swift:68-103`, `MixesSheet.swift:155`, `LayersSheet.swift:98`, `PageView.swift:166` | M |
| Una sola línea | `PageHorizon` pasa un `mode` a un único `Rectangle`; `TideLine` conserva marcas y halo | `PageView.swift:1199-1278`, `TideLine.swift` | S-M |
| Capa viva con la respiración | `PaintPulse.tick` toma `tide` si existe; el halo lee el mismo valor (3 + 2 × tide pt); test en `PaintBreathTests` | `PaintPulse.swift:40-60`, `PaintBreath.swift`, `SoundLine.swift` | S |
| Arranque en dos pasos; título tras soltar | `.animation(delay: 0.15)` en `lower` y `bar`; `PageTitle.text` lee `levelsAtRest` | `PageView.swift` | S |

Animaciones implícitas para todo lo de contenido; `TimelineView` solo donde hay una señal continua del motor o del dedo (Horizonte, agua, capa viva y, nuevo, la pulsación de Noche); `PhaseAnimator` solo para Noche; presentaciones del sistema, sin transiciones personalizadas. Ninguna pieza añade actividad periódica; la única memoria nueva es el segundo raster durante 1,5 s.

## 5. La navegación revisada

Principio: **radio uno**. Todo lo que no es la página está a un toque de la página y vuelve a la página; ninguna hoja abre otra hoja salvo Pro; toda salida es una palabra visible. Grafito se mantiene: palabras, hairlines, sin iconos ni chevrones. Maquetas: `navegacion.html`.

1. **Página** (día y nocturna). Cabecera: palabra de la prueba de día; de noche, en esa misma línea, "Día". Nombre: título y menú de pulsación larga de día; de noche solo título. Horizonte. Hasta tres filas de nivel (se arrastran). Debajo, cuatro filas que se abren, todas con valor: "Todas las capas · 2 de 11", "Marea · Apagada · pro", "Temporizador · Hasta dormirme · 30 min", "Ajustes" (tinta secundaria, sin valor: es la única que no describe sonido). Barra: Mezclas · Disco · Noche, la única de la app.
2. **Capas**: hoja sobre negro, título "Capas · 2 de 6", once filas de nivel, sin "Mezclas" en la barra, "Cerrar" en cabecera si el dueño revisa 03 §4.10. Pro sobre ella. En instalación nueva, la primera fila en silencio dice "desliza para sonar" hasta el primer arrastre.
3. **Mezclas**: hoja sobre `hoja`, tuyas y de la casa con canal de 8 pt entre bandas y una sola columna de texto, "Guardar…" visible en la fila viva, sin "Ajustes"; elegir una mezcla la baja sola.
4. **Temporizador** y **Marea**: hojas sobre `hoja`, una sola altura cada una, sin barra.
5. **Ajustes**: hoja desde la página; "Lo que no hay" desplegado dentro (siete líneas) junto con el texto de la política de privacidad (A-74) en vez de página empujada. Pro sobre ella.
6. **Noche**: capa; acciones fijas al pie: hueco de "+15 min" o "Madrugada · 20 min", y debajo siempre "Volver". Intro de 10 s con tres frases ("Puedes apagar la pantalla. El sonido sigue.", "Toca para pausar.", "Mantén pulsado o toca Volver."). Pulsación larga y botón de VoiceOver se conservan.
7. **Madrugada**: capa; "Parar" como hoy; entrada añadida desde la segunda línea del estado de la página de 02:00 a 06:00 con la mezcla en silencio; nunca abre la hoja Pro.

| Queja del 25-11 | Respuesta |
|---|---|
| Ajustes escondido en Mezclas | fila "Ajustes" en la página, bajo Temporizador (A-56) |
| Filas sin señal de que abren algo | regla del valor: la que abre lleva valor a la derecha, la que se ajusta lleva línea; toda acción de texto con hairline (A-57) |
| Salir de Noche con pulsación larga | "Volver" visible siempre; la pulsación se queda como atajo y se ve mientras se hace (A-54, A-69) |
| Salir de la página nocturna tocando el nombre | "Día" en la cabecera; el nombre deja de ser botón de noche (A-55) |
| Mezclas y Capas como dos hojas parecidas | Capas sobre negro con cuenta en el título y sin "Mezclas" en su barra; Mezclas sobre `hoja` y con bandas (A-60) |

## 6. Lo que no cambia

- **La noche es negra.** Nada de pintura entre las 21:00 y las 07:00 ni en Noche ni en Madrugada; `NightWindow` sigue siendo una sola constante; el atardecer de 19:00 a 21:00 solo apaga, nunca enciende; a las 21:00 el cerrojo `paintFaded` es final.
- **Un acento.** El Índice `#F0C020` solo mientras suena o bajo el dedo; sigue siendo lo más luminoso de la pantalla con margen 2:1 sobre el pico pintado; ninguna tinta de la paleta pasa a texto; un único elemento de color por pantalla (la línea de nivel teñida de Capas sustituye a la regla pintada, no se suma).
- **De noche no se vende.** Ninguna de las entradas nuevas (Ajustes en la página, Madrugada desde el estado, "Guardar" visible) abre la hoja Pro de noche; las mezclas de la casa siguen cargando recortadas.
- **Nada cambia de posición**, solo de longitud, opacidad o contenido; la Marea (±6 pt) es la única excepción ya aceptada; el Disco deja de moverse con las hojas.
- **Sin paisaje ni figura; sin nombres de artistas.** Las palabras del lenguaje son las de la casa: veladura, empaste, listón, masa, atmósfera, grano, foco, vacío. `color/propiedad-intelectual.md` manda.
- **Todo generado en el iPhone.** Ni una imagen en el paquete (las bandas de Mezclas siguen saliendo del generador de compilación); el sonido muestra a muestra; la misma semilla por (mezcla, día) en la pintura y una sal por arranque en el sonido.
- **Hilo de audio.** AGENTS §4 entero: structs POD, sin heap ni locks, un escritor, duraciones en muestras enteras, coeficientes en `prepare()`, y el único escritor de `SleepNoise/Audio/`.
- **Copy.** Sin afirmaciones de salud, sin palabras de la lista negra; los números salen del código.

## 7. Plan por tandas

Seis tandas ordenadas por valor y riesgo. Cada una deja la app entera, pasa `scripts/verify.sh` y termina con una entrega al dueño: un vídeo del simulador (`xcrun simctl io recordVideo`, 10 fps bastan para medir) y un WAV (render offline del `RenderState` real, 48 kHz) cuando toca sonido. "Horas de máquina" es tiempo de agente con compilación y tests incluidos, no calendario. Reglas de ejecución: una rama por paquete, el único escritor de `SleepNoise/Audio/` para todo lo que toque el motor, `EngineCommand` se toca una sola vez (T2), y ningún paquete de T1 cambia el lenguaje pictórico ni la estructura del motor.

### T0 · Cierre de envío y estabilidad (8 a 12 h de máquina, más tres datos del dueño)

Paquetes: (a) política de privacidad dentro de "Lo que no hay" en EN y ES, chevron fuera, texto desplegado (A-74, A-49); (b) `docs/_config.yml` con `include: [privacy]` y la lista de exclusión, listo para activar cuando lleguen los datos de D-05 (A-75); (c) nota 3.1.1 con lo que deja de estar disponible (A-78); (d) vigilante del motor y los dos `try?` a `catch` (A-01, A-17); (e) `PaintMetricsSubscriber` bajo `#if DEBUG` o bandera, documentos de privacidad iguales, `MXDiagnosticPayload` si se queda en la beta (A-02, A-77, A-81, A-20); (f) tear test con `exhale`, `dissolveSeconds`, `bedDepth` (A-03); (g) metadatos de reserva y palabras clave sin la opción A (A-80, A-86); (h) fechas, guía de copy, README y CHANGELOG, test de marcos, nota del revisor (A-76, A-79, A-84, A-83, A-88).
Ficheros: `SettingsSheet.swift`, `Localizable.xcstrings`, `docs/_config.yml`, `SleepAudioEngine.swift`, `MixerModel.swift`, `OfflineEngine` de tests, `AppRoot.swift`, `PaintMetrics.swift`, `DSPGeneratorTests.swift`, `SettingsTests.swift`, `docs/store/*`, `docs/lanzamiento/*`, `docs/PRIVACY.md`, `docs/privacy/index.md`.
Tests: la política existe en los dos idiomas y pasa `CopyLintTests`; `OfflineEngine.configurationChanged()` que falla y el modelo pasa a pausa con causa `.system` y reintenta; test de fuentes que falla si `PaintMetricsSubscriber` se arranca fuera de la guarda; lista blanca de `import`.
Evidencia: captura de "Lo que no hay" con la política en ES y EN; log del test de reintento.
El dueño ve: la hoja de Ajustes con la política; una tabla con las condiciones de App Review cerradas y las dos que le tocan a él.

### T1 · Lo que más se nota con menos riesgo (14 a 18 h de máquina)

Es la tanda que más cambia la percepción: toca geometría, orden y constantes, nunca el lenguaje pictórico ni la estructura del motor.
Paquetes: (a) ventana sin cortes: geometría 2, disolución, velo cuadrático, una sola reserva, con los motivos de hoy encima (A-38); nacimiento de 2 s desde que existe el raster y secado visible, con `PaintPresence` probada (A-39, A-12); `liveOpacity` solo cuando cambia más de 1/256 (A-19). (b) Navegación de radio uno, parte barata: "Volver" en Noche e intro de 10 s con tres frases (A-54, A-62); "Día" en la página nocturna (A-55); fila "Ajustes" en la página (A-56); regla del valor en las filas que abren y hairline bajo toda acción de texto (A-57); Capas sobre negro con cuenta y sin "Mezclas" en su barra (A-60, A-48); Temporizador a una sola altura (A-44); la hoja de Mezclas baja sola al elegir y filas y nombre cambian con desfase (A-68, parte S); título tras soltar (A-73); `docs/design/NAVEGACION.md` (A-66). (c) Mezclas: canal de 8 pt entre bandas y una sola columna de texto (A-41, parte M); reglas de Capas fuera y línea de nivel teñida con la tinta base mientras suena (A-42); Horizonte en reposo a `texto3` 1 pt (A-43, parte S); texto fantasma (A-51). (d) Sonido sin estructura: trims a −21 dB(A) ±1,5 con test, estante del blanco, paso alto del marrón, recetas de la casa (A-26, A-35); `FadeShape.decibel` para el fundido final y Madrugada (A-28); ley en dB del eje de Noche y de las capas con remapeo de las mezclas guardadas (A-34); `preferredIOBufferDuration` 85 ms con el A/B anotado en el protocolo de batería (A-16). (e) Limpieza pequeña: `loadedMixWasStripped` con una sola fuente, `private(set) levels`, un solo `onChange(of: scenePhase)` (A-07, A-08, A-14).
Ficheros: `PaintScene.swift`, `PaintVeil.swift`, `PaintWindow.swift`, `PaintStore.swift`, `PaintPulse.swift`, `PageView.swift`, `NightScreen.swift`, `BedtimeScreenPolicy.swift`, `FullScreenControl.swift`, `MixesSheet.swift`, `LayersSheet.swift`, `SheetStyle.swift`, `TimerSheet.swift`, `EditorialRow.swift`, `TextAction.swift`, `LevelRule.swift`, `SoundLine.swift`, las once texturas (solo constantes), `SampleRamp.swift`, `FadeShape.swift`, `TimerChoice.swift`, `MixerModel.swift`, `AudioSessionConfigurator.swift`, `Localizable.xcstrings`.
Tests: `PaintEngineTests` con salto máximo ≤ 8/255 entre filas fuera del Horizonte en las cuatro casas y las once sueltas, pico ≤ 0,28, determinismo; `PaintPresenceTests` (nace, se seca, vuelve, fundido final, cerrojo nocturno); `DSPGeneratorTests` con ventana de ±1,5 dB(A) por textura; test de `FadeShape.decibel` (nivel a −25 dB en la mitad del fundido); `NightCoverTests` y `NightLogicTests` con la fila "Volver" y la intro de 10 s; test de la fila de Ajustes en la página; `MixCodecTests` del remapeo en dB.
Evidencia: capturas `-pageState` de `rest`, `playingTwo`, `windowSeaWind`, `tide`, `mixes`, `layers`, `nightEnter`, `nightEnded`, `timerAsleep` antes y después; perfil de luminancia por filas de la ventana (sin saltos > 8); vídeo de Play con el perfil YAVG subiendo durante ≥ 15 fotogramas; medidas dB(A) de las once texturas.
El dueño ve y oye: un vídeo de 90 s del simulador (Play desde reposo, cambio a "Mar y viento" desde Mezclas, abrir Capas, entrar en Noche y volver con "Volver", salir de la página nocturna con "Día", abrir Ajustes desde la página) y un WAV de 2 min con las once texturas al 100 % a igual sonoridad seguidas del fundido final de 30 s nuevo. Decide después si T4 sigue o si la ventana 2 con los motivos de hoy ya le vale para 1.0.

### T2 · Sonido con vida (24 a 32 h de máquina)

Paquetes, en este orden y un PR por paso: (a) generador `xoshiro256**` con `jump()` por textura y canal, sal por arranque, tests de vectores y flujos disjuntos, fichas y `capas.nota` (A-27, A-06); sin cambio audible. (b) Texturas estéreo: `Stereo`, `BassShare`, `EventVoice`, `RenderState.mix` nuevo; primero migración tal cual midiendo correlaciones (A-24). (c) `SlowDrift`, `AsymFollower`, `Rotor`; retirada de todos los senos de nivel, un PR por textura con su lámina y la autocorrelación de 300 s en el test (A-22, A-05, A-32, A-36 viento). (d) Lluvia completa (A-23). (e) Océano por olas; Marea con curva asimétrica, peso inicial 0,6 y retirada en dos rampas (A-30, A-37). (f) `EngineCommand` una sola vez: `gainRampSamples`, `tilt`, `settle`, `eventDensity`, con `SampleRamp` por capa y el fundido cruzado de 1,5 s activo; los otros tres campos quedan en su valor neutro hasta T5 (A-31); `blanketRamp` (A-36); cruce de pintura de 1,5 s en el mismo reloj (A-68, parte M).
Ficheros: `XorShift32.swift` (sustituido), `RenderState.swift`, `EngineCommand.swift`, `CommandDesk`, `SampleRamp.swift`, las once texturas, `Breath.swift`, `SleepAudioEngine.swift:77`, `PaintStore.swift`, `PaintWindow.swift`, `docs/store/ficha-*.md`, `ARCHITECTURE.md`.
Tests: vectores de referencia del generador y 24 flujos sin colisión; correlación bajo 200 Hz ≥ 0,6 y total ≤ 0,1 por textura; autocorrelación de la envolvente de 300 s sin picos ≥ 0,3 tras la decorrelación; "los canales retumban a la vez"; test de desgarro con los cuatro campos nuevos; muestras a escala completa cero; el banco de CPU no sube de 260 ns por muestra con seis capas.
Evidencia: `medidas-sonido.md` regenerada desde el motor real (no el prototipo); láminas por textura; render del cambio de mezcla.
El dueño oye: un WAV de 4 min con las once texturas antes y después (20 s y 20 s) y las tres mezclas de la casa, más el cambio de mezcla con cruce; y ve un vídeo de 30 s del cambio de mezcla con el cruce de pintura. Riesgo: medio; es la única tanda que toca la estructura del motor, y por eso va sola, en ramas pequeñas y con el único escritor de audio.

### T3 · Movimiento y hojas (14 a 18 h de máquina)

Paquetes: (a) Noche en tres fases y barra de estado al final; pulsación visible (A-47, A-69). (b) Hojas hasta la barra: detent propio, una sola `PageBar`, interacción de fondo; barra en ninguna hoja (A-67, A-64); "Cerrar" en cabecera si el dueño revisa 03 §4.10 (A-61). (c) Una sola línea Horizonte y agua; capa viva y halo con la respiración; Horizonte de Noche que respira; velo que sigue el RMS ±8 % (A-70, A-46, A-71, A-52). (d) Hoja de Marea con banda pintada de día y masa `grafito` de noche (A-45). (e) "Guardar" visible; palabra de la prueba con verbo; arranque en dos pasos (A-63, A-65, A-72).
Ficheros: `NightCover.swift`, `PageView.swift`, `FullScreenControl.swift`, `NightScreen.swift`, `SheetStyle.swift`, `MixesSheet.swift`, `LayersSheet.swift`, `PageBar.swift`, `TideLine.swift`, `TideSheet.swift`, `SoundLine.swift`, `PaintPulse.swift`, `PaintBreath.swift`.
Tests: `NightCoverTests` con las fases y su orden en los dos sentidos y con Reducir movimiento; `FullScreenControlTests` con `holdProgress`; `PaintBreathTests` con la capa viva siguiendo `tide`; test de que ninguna hoja lleva `PageBar`; capturas AX5 de las hojas con el detent nuevo.
Evidencia: mosaicos a 10 fps de la entrada y salida de Noche (ninguna superposición de reloj y filas); vídeo de abrir Mezclas (el Disco no cambia de cota); seguimiento de la línea en el relevo a la Marea (sin hundimiento de luminancia).
El dueño ve: un vídeo de 60 s (entrar en Noche, mantener pulsado y ver la pantalla soltarse, volver; abrir y cerrar Mezclas y Capas con el Disco quieto; encender la Marea y ver la ventana respirar).

### T4 · Pigmento 2 (40 a 55 h de máquina, una semana de calendario para la medida de batería)

Paquetes: (a) `Pigment.swift`: `Palette2`, `ribbonFlat`, `wash`, `focusField`, `ragged`, polígono con gradiente, `smootherstep`, `dissolve`. (b) `PaintScene.swift`: foco y lado por semilla, `PaintComposition` de tres planos, los once constructores, "lluvia no dominante = velo". (c) `PaintRasterizer.swift`: cuatro bitmaps (atmósfera A y B a 1,5x, seca, viva), lienzos de banda recortados (A-18), cálculo de `k`. (d) `PaintBreath`, `PaintPulse`, `PaintWindow`: rango `0,55 k` a `1,0 k`, deriva de 90 s, cuatro imágenes. (e) `PaintPolicy` con `dusk`. (f) `scripts/paint/PaintGenerator.swift`: bandas recortadas de la composición (A-41, parte L). (g) Decisión del dueño sobre la ventana seca en reposo de día (A-43). (h) Medida de batería de una hora pintada frente a negra en dispositivo con MetricKit en una build de depuración.
Tests: `PaintEngineTests` ampliados (pico ≤ 0,28, salto ≤ 8/255, mediana ≤ 0,012, determinismo de dos ejecuciones, snapshots de ocho ventanas); `PaintPolicyTests` con `dusk`; `HousePaintTests` con el recorte de 64 × 72.
Evidencia: lámina antes y después regenerada desde la app (no desde `pigmento2.html`); prueba de ojo de cinco segundos de 12 §7 fase 0 con tres personas y las once ventanas (aceptación: ninguna respuesta figurativa salvo, como mucho, la hoguera).
El dueño ve: un vídeo de 2 min a las 18:00, 19:30, 20:45 y 21:00 del reloj de depuración (`-pageClock`) con las cuatro casas, la deriva de la atmósfera y la Marea; la lámina de Mezclas. Riesgo: medio alto (batería con cuatro capas; la brasa). Por eso va después de T1, que ya quita los cortes, y solo si el dueño quiere más que la ventana 2 con los motivos de hoy.

### T5 · Las texturas restantes, el arco y el timbre (40 a 50 h de máquina; 1.0.1 o 1.1)

Paquetes: trueno compuesto y lejano (A-25); hoguera con brasas (A-29); arroyo de tres bandas y cabina con ventilación (A-33); bus de timbre con compensación (N-04); arco de la noche movido por `SleepTimerController` (N-06); Madrugada desde la segunda línea del estado (A-59); la fila de nivel que enseña a arrastrar y se enciende al toque, con decisión del dueño (A-58); `SessionSnapshot` como gancho para widgets (A-10).
Tests: los de T2 por textura; `SleepTimerTests` con `settle` subiendo en 45 min; test de que Madrugada desde la página nunca abre Pro; test del snapshot.
El dueño oye: un WAV de 3 min con trueno, hoguera, arroyo y cabina antes y después, la lluvia al empezar y asentada, y Rosa y lluvia con el timbre a −0,7, 0 y +0,7. Ve: un vídeo de 30 s de Madrugada desde la página a las 03:00 del reloj de depuración.

Resumen: T0 8 a 12 h, T1 14 a 18, T2 24 a 32, T3 14 a 18, T4 40 a 55, T5 40 a 50. Si el calendario de D-03 (18-12) manda, el corte razonable para 1.0 es T0 + T1; T2 y T3 para 1.0.1; T4 y T5 para 1.1.

## 8. Decisiones que necesita el dueño

1. Si T1 basta para 1.0 o si espera a T4 (Pigmento 2 entero) antes de enviar.
2. Ventana seca en reposo de día con una mezcla cargada (A-43), contra la letra de 12 §2.4 "sin sonido no hay pintura".
3. "Cerrar" en la cabecera de las hojas (A-61), que exige revisar 03 §4.10.
4. Que un toque en una fila en silencio la encienda a su nivel por defecto (A-58).
5. La brasa de la hoguera: lente más columna (como en los renders) o solo columna con un trazo claro.
6. MetricKit: fuera de Release, o bajo bandera para la beta con los cuatro documentos iguales.
7. Los tres datos de la política de privacidad (D-05) y la fecha de envío (D-03).

## 9. Materiales

En `docs/design/direccion-2/`: `pigmento2.html` (generador de referencia con conmutador antes y después, interfaz y velo, movimiento, Marea, hora y nivel; `?scene=<id>&mode=<before|after>&hora=<h>` para un render aislado y `?sheet=bands` para las bandas), `coreografia.html` (las cuatro coreografías con sus tiempos), `navegacion.html` (mapa y maquetas de radio uno), `paleta2.md`, `medidas-pigmento2.json`, `medidas-sonido.md`, `calibracion-sonoridad.csv`, `generador-prueba.txt`; `laminas/` (pintura antes y después, atardecer, bandas, los tres cortes de hoy, las bandas de hoy, nacimiento de la pintura y entrada a Noche en fotogramas, espectrogramas de las once texturas antes y después, lluvia, océano, trueno y hoguera a tamaño grande, fundido cruzado y Marea, arco y timbre); `audio/` (los nueve montajes de §3.3). El prototipo SwiftPM de sonido, los renders WAV largos, las 238 capturas y los vídeos quedaron fuera del repo por tamaño y se regeneran con lo descrito en la auditoría §2.
