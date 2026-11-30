# Protocolo de batería · pintura, hora negra y noche de audio

Fecha: 30-11-2026. Condición de envío (D-58). Sale de `PRUEBAS-EN-DISPOSITIVO.md` §11.1 y de `PaintMetricsSubscriber`. Ninguna cifra de esta tabla se publica, ni en la ficha ni en un documento del repositorio, hasta que esté medida en un iPhone y escrita aquí a mano. El simulador no sirve: no entrega resúmenes de MetricKit.

Lo que ya está decidido, y no es una propuesta:

- Una hora pintada (20:00 a 21:00, pantalla encendida) frente a otra hora igual con Pintura en Nunca.
- Pasa si la hora pintada no cuesta más de un punto de batería que la negra, y si la luminancia media del día pintado no dobla la del día negro.
- Si no pasa, se sube el velo o la ventana baja a 180 pt antes de enviar. El ajuste "Nunca" es la salida si la medida sale mal (`PRUEBAS-EN-DISPOSITIVO.md` §11.1).
- La noche de audio es la de `PRUEBAS-EN-DISPOSITIVO.md` §1.A: pantalla bloqueada, sin cable. El plan no fija un umbral para esa noche. La orientación de esa guía, que no es una cifra del plan: si ocho horas con la pantalla apagada se llevan más de una quinta parte de la batería, se enseña a Claude con el tiempo en segundo plano. Tampoco se publica.

## 1. Qué mide cada cosa

El porcentaje de batería lo apuntas tú, en Ajustes o en la pantalla de bloqueo, al empezar y al acabar. MetricKit no lo guarda.

`PaintMetricsSubscriber` escucha MetricKit. iOS entrega el resumen del día anterior, una vez al día, y solo en un iPhone. La app guarda `averagePixelLuminance` (0 a 100, `MXDisplayMetric`) y `cpuSeconds` (`MXCPUMetric.cumulativeCPUTime`) en `Documents/paint-metrics.json` y en las preferencias (`sleepnoise.paint.metrics.v1`). Sin red. El fichero no entra en las copias de seguridad. Se conservan 30 días de muestras.

Ese resumen es del día entero, no de la hora. Por eso la hora pintada y la hora negra van en días distintos, y el resto de cada día se mantiene parecido: si no, la luminancia y la CPU no se pueden comparar. El porcentaje que anotas sí es solo de esa hora.

## 2. Preparar el iPhone

Común a las tres medidas. Lo que el repositorio ya pide va sin marca. Lo que no está escrito allí va marcado como propuesta: si no lo cambias, se hace así para que las dos horas se puedan restar.

- [ ] Un iPhone, no el simulador. Build de la app que vas a enviar. Anota versión y build (`project.yml`: `MARKETING_VERSION` y `CURRENT_PROJECT_VERSION`).
- [ ] Desenchufado. Con el cable el porcentaje no dice nada (`PRUEBAS-EN-DISPOSITIVO.md` §1).
- [ ] Brillo fijo y anotado, el mismo en las dos tardes. El repositorio no fija el tanto por ciento. **Propuesta:** 50 %, sin brillo automático, para que ninguna de las dos tardes quede en el atenuado de noche.
- [ ] **Propuesta, solo las dos tardes:** modo avión, para que la radio no se coma la diferencia. La noche de audio no lleva modo avión: el despertador real tiene que sonar (§1.A).
- [ ] Carga de partida. La noche empieza al 100 % (§1.A). **Propuesta para las dos tardes:** el mismo porcentaje en las dos, 80 % o más, desenchufado, anotado. Si no, un punto de batería no compara.
- [ ] **Propuesta:** ninguna otra app en primer plano, modo de bajo consumo apagado, y la misma mezcla en las dos tardes ("Rosa y lluvia", la de la prueba de cinco segundos, §11.2).
- [ ] Anota el brillo, la carga de partida y si el modo avión estaba puesto. Esos tres entran en la tabla.

## 3. Las tres medidas

Una de cada una. El repositorio no pide repetirlas. **Propuesta:** si la hora pintada queda a menos de un punto del umbral (cuesta entre cero y un punto más que la negra, o la luminancia queda entre una vez y el doble), se repite la pareja de tardes una sola vez antes de decidir el velo. Una noche basta.

### 3.1 Hora pintada

Día A, de 20:00 a 21:00. Página de día, Pintura en "De día", mezcla sonando, pantalla encendida, brillo fijo. A las 21:00 la pintura se funde sola. Anota el porcentaje al empezar y al acabar. No toques el iPhone durante la hora.

### 3.2 Hora negra

Otro día, la misma franja, el mismo brillo, la misma mezcla sonando. Ajustes › Pintura › Nunca: la página se queda negra toda la hora. Mismos apuntes.

### 3.3 Noche solo de audio

`PRUEBAS-EN-DISPOSITIVO.md` §1.A, entera. Pantalla bloqueada, sin cable, despertador real, Manto. No es una hora de pintura: la pantalla está apagada y la pintura de noche no se dibuja. Anota porcentaje al acostar y al despertar, horas dormidas, y si el iPhone estaba caliente. El paso 10 de esa prueba (tiempo en segundo plano) acompaña el apunte.

## 4. Leer el diagnóstico local

Al día siguiente de cada medida, no antes: MetricKit trae el día que ya pasó.

- [ ] Abre la app y déjala un momento en primer plano, para que entregue el resumen.
- [ ] Xcode › Window › Devices and Simulators › el iPhone › los tres puntos de la app › Download Container. Dentro, `AppData/Documents/paint-metrics.json`.
- [ ] En una build de depuración, el argumento de lanzamiento `-paintMetricsDump` imprime el mismo JSON al arrancar. Una build de TestFlight no lleva ese argumento: vale el contenedor.
- [ ] De cada muestra usa `begin` y `end` para saber qué día es, `averagePixelLuminance`, `cpuSeconds` y `appVersion`. El porcentaje de batería no está en el JSON: es el que apuntaste.

Si el JSON no aparece al día siguiente, la muestra no existe. No se inventa un número.

## 5. Umbral

| Comparación | Pasa | No pasa |
|---|---|---|
| Hora pintada menos hora negra, en puntos de batería que tú anotaste | 1 punto o menos | Más de 1 punto. Se sube el velo o la ventana baja a 180 pt antes de enviar |
| `averagePixelLuminance` del día pintado frente al día negro | No llega al doble | Lo dobla o lo pasa. El mismo arreglo |
| Noche de audio, pantalla apagada, unas ocho horas | El plan no pone cifra. Orientación de §1, no publicable: una quinta parte o menos | Más de una quinta parte: se enseña a Claude con el tiempo en segundo plano. No se publica |

## 6. Tabla

Se rellena en un documento tuyo. Al repositorio solo llega el hecho de si pasó o no, sin la cifra, cuando esté medido. Hasta entonces las celdas se quedan vacías.

| Medida | Día | Brillo | Avión | Batería al empezar | Batería al acabar | Puntos | Luminancia del día | CPU del día (s) | ¿Pasó? |
|---|---|---|---|---|---|---|---|---|---|
| Hora pintada | | | | | | | | | |
| Hora negra | | | | | | | | | |
| Hora pintada, segunda vez (solo si hace falta la propuesta del §3) | | | | | | | | | |
| Hora negra, segunda vez | | | | | | | | | |
| Noche de audio | | pantalla apagada | no | 100 % | | | | | |

Repeticiones hechas: una pareja, o dos si se aplicó la propuesta del §3.

Decisión antes de enviar, sin cifras: pasa y se queda el velo / se sube el velo / ventana a 180 pt / Pintura en Nunca para el envío.
