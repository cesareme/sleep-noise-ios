# TestFlight · archivo en el Mac, sin subir

Fecha: 30-11-2026. Cómo deja el dueño un `.ipa` en su Mac y cómo lo sube él, a mano. Este repositorio no sube nada a Apple y no entra en App Store Connect.

El camino largo sigue siendo `GUIA.md` §11 y §12. Los textos que se pegan en TestFlight y el formulario son los de `BETA.md`: si uno cambia, se cambian los dos. Aquí está el archivo, la regla del número de build y el mismo plan de beta (10 a 15 personas, cinco noches).

## 1. Antes de archivar

- [ ] Cuenta de desarrollador y firma en este Mac (`GUIA.md` §1 y §2). `Config/Local.xcconfig` existe, no aparece en `git status`, y su `DEVELOPMENT_TEAM` es el tuyo, no el ejemplo del fichero de plantilla.
- [ ] `main` al día, con la CI en verde, y el commit que quieres probar es el que vas a archivar.
- [ ] Xcode y XcodeGen instalados. El simulador lo elige `scripts/verify.sh --ci`, salvo que definas `SN_SIM`.

El acuerdo de apps de pago y el producto Pro (`GUIA.md` §5 y §6) no hacen falta para producir el `.ipa`. Sin ellos, en TestFlight la hoja Pro dirá que la tienda no responde. `BETA.md` §1 pide las dos cosas antes de invitar.

## 2. Regla del número de build

Viven en `project.yml`. `xcodegen` los vuelve a leer en cada archivo: un número cambiado solo en Xcode se pierde.

| Campo | Qué es | Regla |
|---|---|---|
| `MARKETING_VERSION` | La versión que ve la persona | Se queda en `1.0.0` en todos los builds de la 1.0, beta incluida |
| `CURRENT_PROJECT_VERSION` | El build (`CFBundleVersion`) | Un entero. El primero puede ser `1`. Cada subida que App Store Connect acepte necesita un entero mayor que el anterior |

El script no cambia ninguno de los dos. Para subir el build: edita `CURRENT_PROJECT_VERSION` en `project.yml`, haz commit de ese cambio y archiva ese commit. Si `project.yml` tiene cambios sin commit, el script se para. Si en este Mac ya archivaste el mismo entero, también se para: no sirve de nada exportar otra vez el mismo build.

## 3. Archivo local

En la carpeta del repositorio:

```text
scripts/archive-testflight.sh
```

Hace, en este orden: `xcodegen generate`, `scripts/verify.sh` (la puerta entera, Debug y Release), el archivo Release y la exportación de un `.ipa` a `.build/export/`. Tarda lo que tarde `verify.sh` y, después, otro archivo.

No llama a `altool`, ni a `notarytool`, ni a Transporter. `Config/ExportOptions.plist` lleva `method` `app-store-connect`, firma automática y `destination` `export`. El `teamID` de ese fichero es el marcador `TEAM_ID`: no se sustituye en Git. El script lee el equipo de `Config/Local.xcconfig` y lo escribe solo en una copia bajo `.build/`, que borra al terminar. No imprimas ese fichero local ni lo subas.

Termina con `ARCHIVE OK` y la ruta del `.ipa`, o con `ARCHIVE FAIL`. El archivo de Xcode queda en `.build/SleepNoise.xcarchive`. Nada de `.build/` se versiona.

## 4. Subida, a mano

Cuando quieras que el build exista en TestFlight, lo subes tú. El script ya se ha detenido.

- [ ] Xcode, menú Window, Organizer. Abre `.build/SleepNoise.xcarchive` si no aparece solo. Pulsa **Distribute App**, destino App Store Connect, **Upload**. Firma automática. (*Comprobar en la pantalla*: los nombres cambian entre versiones de Xcode.)
- [ ] O abre la app Transporter y arrastra el `.ipa` de `.build/export/`.
- [ ] Espera el correo de Apple o mira la pestaña TestFlight: primero dice que está procesando.
- [ ] El proyecto declara que no usa cifrado propio (`ITSAppUsesNonExemptEncryption` en `false`). Si Connect pregunta por exportación, la respuesta está en `docs/store/privacidad.md` §3.

No hay un comando de este repositorio para ese paso. No lo añadas a `archive-testflight.sh`.

Lo que cambia en un build de TestFlight frente a uno lanzado desde Xcode está en `GUIA.md` §11: no hay estados de depuración, no se usa la tienda local, y comprar en TestFlight no se cobra ni pasa a la tienda.

## 5. Grupo de beta

`BETA.md` y `GUIA.md` §12. Entre diez y quince personas, grupo externo (familia y amigos no son usuarios internos), cinco noches. Para enviar a revisión el 11-12-2026, el build tiene que estar en revisión de beta hacia el 02-12 y las cinco noches empiezan hacia el 04-12. Si no cabe, la segunda fecha es el 18-12 (`DECISIONES.md`, D-03).

Los correos de quienes prueban se escriben solo en App Store Connect. Al repositorio no llega ningún nombre.

- [ ] Información de la prueba, correo de comentarios y "Qué probar": los bloques de `BETA.md` §3.
- [ ] Invitación: `BETA.md` §2. Incluye que comprar en la beta no cuesta, que esa compra no pasa a la tienda, que de noche no se abre Pro y que la prueba de 7 noches se gasta en ese iPhone (D-54).
- [ ] Hecho cuando esas personas han dormido al menos tres de las cinco noches y tienes sus respuestas, sin nombres (`GUIA.md` §12).

## 6. Qué miran quienes prueban

El texto de "Qué probar", el mismo de `BETA.md` §3. Una cosa cada noche, como dormirían de verdad.

1. Play, "Todas las capas", un nivel arrastrado, temporizador y pantalla apagada. Por la mañana: si sonó, si se fundió y si sonó el despertador.
2. Una mezcla de la casa, una mezcla propia guardada desde su nombre, y el otro modo del temporizador (Manto, el que termina a una hora).
3. De día, entre las 07:00 y las 21:00, la pantalla de Pro. Comprar no cobra en TestFlight. De noche, la Marea con el océano.
4. Auriculares o altavoz, quitarse los auriculares mientras suena, una llamada o un mensaje, y los controles de la pantalla de bloqueo.
5. "Madrugada" si se despiertan, y por voz "Pon SleepNoise" y "Pausa SleepNoise".

Que anoten un clic, un corte o un salto, algo demasiado brillante o difícil de leer a oscuras, algo que no encontraron y la batería de la noche. Ninguna cifra de batería de esa nota se publica hasta medirla aparte (`PROTOCOLO-BATERIA.md`).

## 7. Formulario

El mismo de `BETA.md` §5. Se manda el quinto día. No pide nombre. Las respuestas se quedan en un documento tuyo.

```text
SleepNoise · cinco noches

1. ¿Qué iPhone tienes y con qué versión de iOS? (Ajustes, General, Información.)
2. ¿Cuántas de las cinco noches la usaste?
3. ¿Por dónde sonaba: auriculares (¿cuáles?) o el altavoz del iPhone?
4. ¿Sonó toda la noche, o hasta donde le pediste? Si se cortó, ¿qué noche y qué estaba pasando?
5. ¿Oíste algún clic, un salto de volumen o algo que se repite? ¿En qué sonido?
6. ¿Qué sonidos usaste más? ¿Hay alguno que no te suene a lo que dice su nombre?
7. ¿El final del temporizador te despertó o te molestó alguna vez?
8. A oscuras, ¿hubo algo demasiado brillante, demasiado pequeño o difícil de tocar?
9. ¿Hubo algo que buscaste y no encontraste, o que no entendiste?
10. ¿Probaste Pro o la prueba de 7 noches? ¿Algo confuso al comprar o al restaurar?
11. ¿Cuánta batería gastó en una noche, más o menos? ¿El iPhone se calentó?
12. Si pudieras cambiar una sola cosa, ¿cuál sería?

Algo más que quieras contar:
```

El inglés, letra a letra, está en `BETA.md` §5. No se reescribe aquí para no tener dos formularios.
