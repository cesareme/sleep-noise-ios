# Lista del dueño · de hoy al envío del 11-12-2026

Fecha: 30-11-2026. Una sola lista, corta, para llegar a revisión el viernes 11-12-2026. El detalle está en `GUIA.md`, `PRUEBAS-EN-DISPOSITIVO.md`, `BETA.md`, `TESTFLIGHT.md`, `PROTOCOLO-BATERIA.md`, `DECISIONES.md` y `docs/store/`. Si un día se pasa y las cinco noches de la beta no caben, la segunda fecha es el 18-12-2026 (`DECISIONES.md`, D-03).

Nada de esta lista se escribe con datos personales. El nombre legal, la dirección de contacto, el teléfono del revisor y los correos de quienes prueban viven en App Store Connect o en un PR posterior, cuando tú los des. El plazo de los correos ya es 30 días, en `docs/privacy/index.md` y en `docs/PRIVACY.md`. El nombre legal y la dirección de contacto siguen con su marcador, y los dos ficheros se rellenan juntos.

Quién: **Dueño** es quien entra en GitHub, en App Store Connect y en el iPhone. **Claude** abre el PR cuando el paso es de código. Cursor no fusiona.

| Día | Qué | Quién |
|---|---|---|
| Mar 01-12 | Proteger `main`: pull request obligatorio, el check `verify` obligatorio, sin push forzado y sin borrar la rama. Aprobaciones requeridas en 0, también para administradores (`GUIA.md` §3). Con una sola cuenta de GitHub, no marques la revisión de propietarios | Dueño |
| Mar 01-12 | `CODEOWNERS` para `scripts/`, `.github/` y `project.yml`. El fichero solo impide algo si otra cuenta revisa: mientras no la haya, no se exige esa revisión (D-45). Si la hay, Claude escribe el fichero el mismo día | Dueño; Claude si hay segunda cuenta |
| Mar 01-12 | Confirmar o no el icono "La regla y la marea". La propuesta está en `DECISIONES.md` §9 y no es una aprobación. Míralo en claro y en oscuro, en la pantalla de inicio. Si no vale, se devuelve antes de las capturas | Dueño |
| Mar 01-12 | App Store Connect. Identificador de paquete `com.cesareme.sleepnoise` (`project.yml`). Compra no consumible `com.cesareme.sleepnoise.pro` (`AccessPolicy.proProductID`), 29,99 € una vez con España de referencia, sin precio de salida, En familia activado. Nombre y descripción, los de `docs/store/compra-integrada.md`. El primer producto se envía con la versión | Dueño |
| Mar 01-12 | Decidir los dos datos que faltan de la política: nombre legal o razón social, y dirección de contacto (D-05). El plazo ya es 30 días. Esos dos no van en el repositorio hasta que quieras que sean públicos | Dueño |
| Mié 02-12 | Rellenar `AppLinks` en `SleepNoise/Features/Pro/ProSheetLogic.swift`: `appStoreID` (el número de la app, el de "Escribir una reseña") y `authorAddress` (la dirección pública, la de "Escribir al autor" y la misma de la política). Hoy los dos están vacíos (D-07). Claude abre el PR; tú compruebas las dos filas en el iPhone | Dueño da los dos datos; Claude el PR |
| Mié 02-12 | Publicar la política. Claude rellena los dos huecos que quedan (nombre y contacto) en un PR. Pages solo cuando no quede ningún corchete: rama `main`, carpeta `/docs`, y publicado nada más que `privacy/` (`docs/store/README.md`; la lista de exclusión ya incluye `lanzamiento`). `/privacy/` abre. `/store/`, `/research/`, `/design/` y `/lanzamiento/` dan 404. Esa URL es la de privacidad y puede ser la de soporte (D-19) | Dueño activa Pages; Claude el PR |
| Mié 02-12 | Subir el build de TestFlight (`TESTFLIGHT.md`). En el Mac, `scripts/archive-testflight.sh` deja el `.ipa` en local y no lo sube; la subida la haces tú. `GUIA.md` §11 es el mismo camino a mano. `main` en verde. La revisión de la beta no tiene plazo; la cuenta de la guía pide tenerla en marcha este día para que quienes prueban empiecen el 04-12 | Dueño |
| Mar 01-12 y mié 02-12, de 20:00 a 21:00 | Medida de batería con MetricKit, condición de envío (D-58). El protocolo, con la noche solo de audio y la tabla, está en `PROTOCOLO-BATERIA.md`; el umbral es el de `PRUEBAS-EN-DISPOSITIVO.md` §11.1. Si la hora pintada cuesta más de un punto de batería que la negra, o la luminancia pinta el doble, se sube el velo o la ventana baja a 180 pt antes del 11-12. Ninguna cifra se publica hasta medirla. No es puerta del primer build de TestFlight; sí lo es del envío | Dueño mide; Claude cambia el velo si los números lo piden |
| Jue 03-12 | El resto de la sección 11: bandas de Mezclas, ventana, reglas de Capas, y la prueba de cinco segundos con diez personas (§11.2, también condición de envío). Si más de tres dicen "fondos", "pinturas" o "cuadros", mismo arreglo que la batería, antes del 11-12 | Dueño |
| Jue 03-12 | Capturas. Claude ejecuta `scripts/screenshots.sh` sobre el build que se envía. Catorce PNG de 1320×2868, siete en inglés y siete en español, solo iPhone: no hay juego de iPad. Tú las miras y las subes. Titulares en `docs/store/ficha-en.md` y `ficha-es.md` | Claude genera; Dueño sube |
| Vie 04-12 a mar 08-12 | Beta de TestFlight: cinco noches, de 10 a 15 personas, grupo externo. Invitación, qué probar y formulario: `BETA.md` y `TESTFLIGHT.md`. Los correos no se escriben en el repositorio. Hecho cuando esas personas han dormido al menos tres noches y tienes sus respuestas, sin nombres | Dueño |
| Mié 09-12 y jue 10-12 | Corregir lo que salga de la beta y de las pruebas (S-11). Un build nuevo si hace falta | Claude; Dueño sube el build |
| Vie 11-12 | Enviar a revisión (`GUIA.md` §13). Build probado, producto Pro añadido a la versión, notas de `docs/store/notas-revision.md`, publicación manual (D-49). La política se lee en la URL y dentro de la app | Dueño |

## También antes del 11-12

Condiciones de envío que esta tabla no repite y que siguen abiertas. Sin ellas no se envía, o se envía a sabiendas.

| Día | Qué | Quién |
|---|---|---|
| Mar 01-12, noche | `ESCUCHA.md`: sí, no o retocar por textura. La que no pase no entra (D-04) | Dueño |
| Mar 01-12 a jue 03-12 | El resto de `PRUEBAS-EN-DISPOSITIVO.md`: una noche entera con medida de energía (§1, D-14), interrupciones, auriculares, Atajos, bloqueo, compra en sandbox (§8, D-13; hace falta el acuerdo de apps de pago y el producto), prueba de 7 noches y actualización. VoiceOver, media hora (D-15) | Dueño |
| Antes del 11-12 | La política, dentro de la app, en "Lo que no hay" (D-06). Hoy esa página no la lleva. Mejor el texto que un enlace. Claude, cuando digas si es el texto o el enlace | Dueño decide; Claude el PR |
| Vie 04-12 | Nombre definitivo. Sin noticia en contra, SleepNoise (D-02) | Dueño |
| Al marcar países | China continental fuera mientras no se compruebe `CallKit` (D-51) | Dueño |

Lo que ya no está en esta lista: "nunca se repite" / "never loops" (D-11, cerrada el 30-11-2026 por texto) y la háptica de Ajustes (D-28: no se construyó; el plan ya lo dice).
