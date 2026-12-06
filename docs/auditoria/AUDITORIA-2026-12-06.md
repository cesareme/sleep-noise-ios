# Auditoría completa de la repo · SleepNoise 1.0 · 06-12-2026

Estado auditado: `main` en `e9ae182` (tras los PR 23 y 24), leído desde la rama `claude/auditoria-direccion-2`. Seis lentes independientes (código y arquitectura, sonido y DSP, interfaz visual, navegación y usabilidad, privacidad y App Review, rendimiento y batería) más tres lentes de dirección (imagen, sonido, movimiento) cuyo resultado está en `docs/design/13-DIRECCION-2-IMAGEN-SONIDO-MOVIMIENTO.md`. Materiales reutilizables (maquetas HTML, láminas, audios antes y después, medidas) en `docs/design/direccion-2/`.

Convenciones: severidad bloqueante (impide enviar o impide una tarea básica), mayor (se nota o rompe una regla de la casa), menor. Coste S (horas), M (uno a tres días), L (una semana o más). "Tanda" remite al plan por tandas del documento 13: T0 es el cierre de envío, T1 a T5 son las tandas de dirección, 1.0.1 y 1.1 son versiones posteriores. Cada hallazgo cita fichero y línea, captura o medida. Las cotas de interfaz son del simulador iPhone 17 (402 × 874 pt, 3x) salvo que se diga otra cosa; las medidas de audio salen de renders offline del `RenderState` real a 48 kHz.

## 1. Resumen de una página

**Salud del repo.** Buena en lo que no se ve y floja en lo que se ve y se oye. El hilo de audio cumple AGENTS §4 (sin heap, sin locks, un escritor, buzón con seqlock y barreras en C, duraciones en muestras, salida acotada); la puerta `scripts/verify.sh` pasa con 754 tests, cero avisos y Release compilado; la privacidad que promete la ficha es la que hace el código (sin red, sin identificadores, sin permisos, llavero solo de este aparato, StoreKit 2 verificado); el coste de CPU del DSP es el 3 % del presupuesto del búfer con seis capas y Marea en un núcleo de eficiencia. No hay fugas visibles por lectura, ni temporizadores periódicos cortos en segundo plano, ni código de depuración en Release.

Lo que falla se agrupa en cinco frentes:

1. **Envío.** Tres condiciones de App Review siguen abiertas y dos dependen del dueño: la política de privacidad no se puede leer dentro de la app (5.1.1), la URL pública no existe y Pages publicaría toda `docs/`, y la nota de la prueba no nombra lo que deja de estar disponible (3.1.1). El calendario de `CHECKLIST-ENVIO.md` está vencido y ningún documento lo dice.
2. **Estabilidad de la noche.** Un fallo de `engine.start()` tras un cambio de ruta se traga con `try?` y nadie reintenta: el modelo cree que suena, el temporizador cuenta y la noche se pierde en silencio. Es el único defecto de código que vale una noche de pruebas en dispositivo antes de la beta.
3. **Sonido mecánico.** Siete texturas modulan nivel o filtro con senos de periodo fijo (de 3 a 40 s) que el oído aprende en dos ciclos; la lluvia es un siseo hasta 20 kHz con un agujero a 800 Hz; todo el campo estéreo está descorrelacionado también bajo 200 Hz y cada gota o chasquido nace al 100 % en un oído; a igual posición del control hay 11 dB(A) de diferencia entre texturas; el fundido final es lineal en amplitud y "no pasa nada durante nueve minutos y se va en tres". El periodo real del generador es de 4 h 8 min en la lluvia, no 24 h 51 min.
4. **Pintura a medio camino.** La ventana Pigmento llega al ojo como un rectángulo con dos cortes horizontales duros (la franja de reserva del Horizonte y la reserva de las filas), los motivos a 1:1 se leen como figura (hierba, fuego dibujado, virutas) y la pintura no nace en 2 s: aparece en un fotograma. Las bandas de Mezclas son cuatro sellos pegados y las reglas de Capas parecen un indicador de scroll.
5. **Navegación.** Las cinco quejas del dueño del 25-11 siguen en pie y hay cuatro callejones sin salida visible: Noche (solo pulsación larga, aviso de 4 s una sola vez), la página nocturna (solo tocando el nombre), la fila de nivel (no responde al toque y nada dice que se arrastra) y Madrugada (sin entrada desde la página).

**Las diez cosas que más importan**, por orden:

| # | Qué | Hallazgos | Tanda |
|---|---|---|---|
| 1 | Política de privacidad legible en la app, URL con `docs/_config.yml` que solo publique `privacy/`, nota 3.1.1 | A-74, A-75, A-78 | T0 |
| 2 | Los dos `try?` del rearranque pasan a `catch`: pausa con causa `.system` y tres reintentos de un disparo solo tras el fallo | A-01, A-17 | T0 |
| 3 | Los cuatro documentos de privacidad diciendo lo mismo sobre MetricKit, que D-58 mantiene en 1.0 bajo bandera para la medida de batería | A-77, A-02, A-81 | T0 |
| 4 | Ventana pintada sin cortes (banda centrada, disolución, velo cuadrático, una sola reserva) y nacimiento real de 2 s desde que existe el raster | A-38, A-39 | T1 |
| 5 | Navegación de radio uno: "Volver" visible en Noche, "Día" en la página nocturna, Ajustes en la página, valor a la derecha en toda fila que abre, Capas con cuenta en el título y sin "Mezclas" en su barra (el fondo negro es decisión del dueño, D-31) | A-54 a A-57, A-60, A-62 | T1 |
| 6 | Sonoridad igualada a −21 dB(A) ±1,5 con test, estante del blanco, paso alto del marrón, fundido final en decibelios | A-26, A-28, A-35 | T1 |
| 7 | Modulador lento estocástico común y retirada de todos los senos; texturas estéreo con graves compartidos y eventos situados; lluvia y océano nuevos | A-22, A-23, A-24, A-30 | T2 |
| 8 | Generador de 64 bits con flujo por textura y canal y sal por arranque; ficha y `capas.nota` corregidas; test de periodo | A-27, A-06 | T2 |
| 9 | Noche en tres fases, pulsación visible, hojas hasta la barra (el Disco no viaja), una sola línea Horizonte y agua | A-47, A-69, A-67, A-70 | T3 |
| 10 | Pigmento 2: foco y vacío, cinco tintas, atmósfera quieta, bandas recortadas de la misma composición | A-40, A-41, A-43 | T4 |

**Qué bloquea el envío de 1.0**: A-74, A-75, A-78 (App Review) y, por criterio de este informe, A-01 (una noche perdida en silencio no se puede enviar a una beta de sueño sin reintento). A-38 y A-54 son bloqueantes de producto, no de tienda: la app se puede enviar con ellos, pero no conviene. Todo lo demás puede esperar a 1.0.1 o 1.1 (§10).

**Condiciones de envío que no son código** y que la repo ya tiene cerradas como tales: la medida de batería de 20:00 a 21:00 y la prueba de cinco segundos (D-58, `PRUEBAS-EN-DISPOSITIVO.md` §11.1 y §11.2), la escucha de las once texturas (D-04, `ESCUCHA.md`), la compra real en sandbox (D-13, §8), una noche entera en el iPhone con medida de energía (D-14, §1) y el recorrido con VoiceOver (D-15). Ninguna está hecha (`CHECKLIST-ENVIO.md`, filas del 01-12 al 03-12 y "También antes del 11-12"); ninguna la cierra una tanda de máquina. A-21 (ninguna cifra de batería ni de arranque en el repo) es la cara de código de la primera y queda como condición de envío, no como menor.

## 2. Método

- Código: lectura de los 171 ficheros Swift, `AtomicBridge.c/.h`, `project.yml`, `Info.plist`, `PrivacyInfo.xcprivacy`, `scripts/`, `.github/`; sin compilar salvo lo indicado.
- Audio: renders offline con el `RenderState` real (20 s por textura al 100 %, 60 s de las cuatro mezclas de la casa, arranques, pausas, fundidos, Marea, envolventes de 600 s); métricas RMS, pico, cresta, dB(A), LUFS y LRA (`ebur128`), correlación L/R total y bajo 200 Hz, octavas, centroide, pico tonal, oscilación y autocorrelación de envolventes; recuento de extracciones del generador por muestra y logaritmo discreto sobre el ciclo de XorShift32. Un prototipo SwiftPM externo sirvió para las medidas "después".
- Interfaz: 119 estados `-pageState` en español y 119 en inglés a tamaño Large, 35 por idioma a `accessibility3`, galería `-gallery`, perfiles de luminancia por fila (ffmpeg `scale=1:ih`) con cotas ±1 pt, tres vídeos a 10 fps con luminancia por fotograma.
- Navegación: mapa de pantallas leído del código, recuento de toques sobre capturas reales del simulador, maquetas en `docs/design/direccion-2/navegacion.html`. Sin toques inyectados.
- Movimiento: paquete XCUITest externo al repo que toca, arrastra y mantiene pulsado mientras `simctl io recordVideo` graba; mosaicos a 2, 10 y 20 fps; curvas de luminancia por región.
- Rendimiento: dos bancos compilados en el Mac con `swiftc -O -wmo` a partir de los mismos ficheros del repo (DSP y raster); lectura para temporizadores, arranque y memoria. Las cifras del Mac se multiplican por 2,5 para estimar un núcleo de eficiencia del iPhone.
- Privacidad y App Review: lectura de fuentes, `grep`, `git ls-files`, los seis documentos de `docs/store/`, los de `docs/lanzamiento/` y `docs/privacy/`.

Nada de lo medido se hizo en un iPhone. Lo que solo se puede ver en dispositivo está marcado como "no verificado" en cada sección.

## 3. Código y arquitectura

### 3.1 Lo que está bien

- **Hilo de audio.** El callback captura cuatro punteros crudos y nunca `self` (`SleepAudioEngine.swift:321-338`); `RenderState` y todo lo que contiene son structs de `Float`, enteros y otros structs, sin `Array`, `String` ni clases; la copia `var render = state.pointee` es un memcpy de unos pocos KB por búfer. Un escritor (`publish`) y un lector sin reintento (`readEngineCommand`) con barreras `seq_cst` al abrir y `release`/`acquire` al cerrar: correcto para un seqlock de un escritor. `SampleRamp` cuenta muestras en `UInt32` y calcula en `Double` (`SampleRamp.swift:85-98`). `softClip`, `clipUnit` (NaN a 0) y `flushDenormal` en cada polo; con ganancia bajo 1e-4 el generador se salta (`RenderState.swift:59-72`). `prepare(sampleRate:)` reescala las tres rampas y la fase de la respiración (`RenderState.swift:159-182`).
- **Temporizadores y observadores.** Todos los `Timer`, `Task`, `DispatchQueue` y `NotificationCenter` del target tienen cancelación o dueño de por vida; los controladores de temporizador, Madrugada y respiración usan un solo `Timer` de un disparo y recalculan del reloj al volver (`appDidBecomeActive`). `SleepAudioEngine.stop` usa `asyncAfter` con token (`:238-247`). Sin fugas por lectura.
- **Compra y prueba.** La carrera de lectura vieja en `PurchaseManager.refreshEntitlements` está resuelta y probada (`testAnOldReadingDoesNotUndoAPurchase`); `createTrial` es solo-añadir con `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly`; migraciones v1 → v2 de mezclas, prueba antigua y temporizador antiguo probadas.
- **Políticas puras extraídas y probadas**: `RoutePolicy`, `InterruptionPolicy`, `SessionPause`, `LayerCap`, `MixLoad`, `NightTouch`, `FullScreenControl`, `LevelTouchSurface`. `NightHarness` permite probar piezas por separado.
- **Debug fuera de Release**: `-pageState`, `-gallery`, `-silentOutput`, `ScriptedProStore`, `PageDebug` (1.070 líneas) y `SystemGallery` enteros bajo `#if DEBUG`; el único `print` fuera está dentro de un `dump()` que solo se llama en Debug.

### 3.2 Lo que falla

**A-01 · mayor · El fallo de rearranque del motor se traga.** `observeConfigurationChanges` hace `try? self.restartIfWanted()` (`SleepAudioEngine.swift:288-295`) y `MixerModel.routeChanged()` hace `try? engine.retargetSampleRateIfNeeded` (`MixerModel.swift:1884`). Si `engine.start()` falla tras un cambio de ruta (auriculares que conectan de madrugada), el motor queda parado, `MixerModel.isPlaying` sigue en `true`, el temporizador cuenta, Now Playing dice que suena y la página dibuja "Sonando" con el Horizonte en hairline (el RMS publicado es 0 porque `outputRMS` mira `engine.isRunning`). `AudioEngineControlling` expone `isStopping` pero no "está renderizando" ni aviso de fallo. `OfflineEngine.configurationChanged` nunca falla, así que ningún test lo cubre. Tras `mediaServicesWereReset` pasa lo mismo con un único intento (`MixerModel.swift:2029-2042`). Arreglo (M): los dos `try?` pasan a `catch`; el `catch` fija `pauseCause = .system` y arma tres reintentos de un disparo (1 s, 5 s y 30 s) solo tras el fallo, comprobando `engine.isRunning` después de cada `start()`; si el tercero tampoco arranca, `stopSound(cause: .system, held: true)` para que la página diga qué pasó al despertar. Sin temporizador rearmado toda la noche: §4.1 y 03 §3.7 ("10 min bloqueado sin actividad periódica salvo el audio") lo prohíben, y un contador de búfers en celda atómica solo tiene sentido en Debug, para el test. Test en `OfflineEngine` con `configurationChanged()` que falle. No verificado en dispositivo: el comportamiento real de `AVAudioEngineConfigurationChange` cuando `start()` falla.

**A-02 · mayor · MetricKit corre en Release y los documentos no coinciden.** `PaintMetricsSubscriber.shared.start()` está en `AppRoot.swift:12`, antes del bloque `#if DEBUG` (13-34); `PaintMetrics.swift:63-72` y `:88-95` escriben cada día luminancia media, CPU e instrucciones en `UserDefaults` (clave `sleepnoise.paint.metrics.v1`, que sí entra en las copias de seguridad) y en `Documents/paint-metrics.json`. Está ahí por decisión cerrada del dueño: D-58 (`DECISIONES.md:164`) y PLAN-SIMPLE §4.3 fila 28 bis meten "el andamiaje de MetricKit para medir" en 1.0 porque la medida de batería de 20:00 a 21:00 es condición de envío; §4.4 y §5.11 son anteriores a esa decisión. Lo que falla es la coherencia: `clear()` no se llama desde ninguna pantalla, "Pintura: Nunca" no detiene la suscripción y los cuatro documentos de privacidad dicen cuatro cosas (A-77). Arreglo (S): la suscripción bajo una bandera de compilación activa en la beta y apagada en el archivo de tienda, con test de fuentes (`CatalogSource`) que compruebe la guarda; `didReceive(_: [MXDiagnosticPayload])` mientras esté activa (A-20); los cuatro documentos con la misma frase. Quitarla de Release del todo deshace D-58 y es la decisión 6 del §8 del documento 13, no un paquete de T0; por eso no está en "qué bloquea el envío" (§11).

**A-03 · mayor · El test de desgarro no cubre tres campos.** `testConcurrentReadsNeverTear` (`DSPGeneratorTests.swift:842-890`) codifica gains, envelopeTarget, rampSamples, envelopeShape, envelopeGeneration, breath.rate/inhale/weight/epoch, masterTarget, masterRampSamples y masterGeneration, y nada más. `breath.exhale`, `breath.dissolveSeconds` y `breath.bedDepth` los lee `RenderState.advanceBreath` (`RenderState.swift:265-288, 304`) y dos de ellos llegaron después del test. §4.9 exige que todo campo de `EngineCommand` entre. Arreglo (S): codificarlos con `value` en el escritor y añadirlos al predicado `consistent`; en el mismo PR, corregir AGENTS §4.9, que cita `ParameterMailboxTests.testConcurrentReadsNeverTear` cuando el test vive en `DSPGeneratorTests.swift:842`.

**A-04 · mayor · Tests atados al reloj real.** El tear test da vueltas 3 s con `Date()` (`DSPGeneratorTests.swift:883`); `testCellConcurrencySmoke` hace 200.000 lecturas contra un hilo (`OutputLevelTests.swift:163-198`); `ProStoreTests` duerme 150 ms contra `StoreTimeouts(product: 0.05)` (`:39, 270, 289`); `waitUntil` sondea 2 s (`ProTrialTests.swift:642-654`). En el runner `macos-26` compartido son los candidatos a rojo intermitente y la puerta no distingue flaky de fallo. Arreglo (M): inyectar un `Clock` en `PurchaseManager.value(within:)`; acotar el tear test por iteraciones del escritor.

**A-05 · menor · §4.6 al pie de la letra.** `StateVariableFilter.setCutoff` calcula `sinf` por muestra en Fan (`FanTexture.swift:47`), Wind (`:44`) y Brook (`:45`); `DropVoice` y `BurstVoice` calculan `expf` y `logf` en cada disparo (`RainTexture.swift:23-27`, `BurstVoice.swift:32-35`). Con las once texturas son 24 `sinf` más 1 `powf` por canal y muestra (`OceanTexture.swift:74` hace `powf(leading, 3)`), más de la mitad del coste del DSP. No rompe tiempo real. Arreglo (S por textura): osciladores recursivos o actualización del cutoff cada 64 muestras; `leading * leading * leading`. La dirección de sonido los elimina de raíz (A-22).

**A-06 · menor · Semillas fijas.** `ChannelGenerators` siembra cada textura con constantes XOR un salt por canal (`RenderState.swift:21-35`); solo el trueno recibe variación por lanzamiento (`SleepAudioEngine.swift:77`). Cada noche los primeros segundos son idénticos bit a bit. Se resuelve con el generador de A-27.

**A-07 · menor · `loadedMixWasStripped` tiene dos fuentes.** Se escribe desde la receta (`load.isTrimmed`, `MixerModel.swift:274, 1106, 1177`) y desde los niveles vivos (`hasMutedLayers(levels)`, `:1584-1585`). Con el océano subido por la Marea durante la prueba y la prueba terminada, el título no dice "sin océano" y la bandera sí: `PageView.isTrimmedName` (`PageView.swift:386-388`) entra en el layout recortado con un título entero. Arreglo (S): una sola fuente, `MixLoad(levels: recipe).isTrimmed`.

**A-08 · menor · Encapsulación.** `@Published var levels` con setter público (`MixerModel.swift:79`): en Release cualquier vista podría saltarse `setLevel` (tope de seis, Pro, persistencia); el único escritor externo es `PageDebug.setLevels` (`PageDebug.swift:865`). `audioError` (`:81`) no lo lee ninguna vista. Arreglo (S): `private(set)` y una extensión `#if DEBUG` con `debugSetLevels`; borrar `audioError`.

**A-09 · menor · Código muerto en Release.** `clampTimerToEntitlement` (`MixerModel.swift:908-917`) no puede hacer nada; `AccessPolicy.timerIsIncluded` ignora `hasFullAccess` (`AccessPolicy.swift:42`); `RouteEvent.resumeRequested` y `RouteAction.startNewSession` solo en tests (`RoutePolicy.swift:33, 66, 121-127`); `FadeCurve.outputGain/shaped` sin llamadas (`FadeCurve.swift:33-45`); `GrafitoSheet` solo en preview y galería (`SheetStyle.swift:12-26`); `InMemoryTrialStorage` (`NightTrial.swift:26-51`) y `hasPendingDowngrade` (`PurchaseManager.swift:209`) son dobles compilados en la app; `smoothedOutputRMS(tau:now:)` sin uso. Arreglo (S): un PR de limpieza.

**A-10 · menor · Deuda para 1.1.** El estado vive en `UserDefaults.standard` sin App Group (`MixStore.swift:15-16` lo advierte) y en memoria; el temporizador no persiste `endDate` (`SleepTimerController.swift:66`); los intents dependen de `IntentBridge.mixer`, `static weak` en proceso (`SleepIntents.swift:7-12`), y cuatro de cinco abren la app. ROADMAP pide un snapshot Codable que no existe. Gancho barato (M): `SessionSnapshot` (isPlaying, loadedMixName, timer.endsAt, sessionLevel) escrito por `MixerModel` en cada cambio a una suite propia.

**A-11 · menor · `MixerModel` con 2.109 líneas y 16 MARK.** Sesión (546-845, 1919-1945), ruta e interrupciones (1750-1917), biblioteca, venta y notas de interfaz en un objeto con cuatro `Timer` y dos `Task`. Arreglo (L, 1.1): extraer `NightSession` y `RouteCoordinator` con el mismo `NightHarness`.

**A-12 · menor · La máquina de estados de la pintura vive en la vista.** Siete `@State` (`PageView.swift:35-52`) y `applyPaint` (`:609-641`) con latch nocturno que ningún test ejecuta. Arreglo (M): struct pura `PaintPresence` con `apply(_:) -> Effect`, probada; la vista solo anima. Conviene hacerlo junto con A-39.

**A-13 · menor · Orden de arranque.** `IntentBridge.attach` dos veces (`AppRoot.swift:21, 31, 38` y `MixerModel.swift:297`); `AudioSessionObserver.start()` y `purchases.start()` solo desde `PageView.onAppear` o `play()`. Un lanzamiento por `PauseIntent` (`openAppWhenRun = false`) crea el modelo sin observador ni tienda; hoy inofensivo. Arreglo (S): arrancar lo que no depende de la vista desde `AppRoot.init`.

**A-14 · menor · Dos `.onChange(of: scenePhase)` en `PageView`** (`:225` y `:265`), uno para la pintura y otro para el modelo, sin orden garantizado. Arreglo (S): un solo handler que llame al modelo primero.

**A-15 · menor · `.notEntitled` quita Pro sin mirar `allowDowngrade`** (`PurchaseManager.swift:545-546`), mientras `.nothing` sí lo respeta; `AppStoreProStore.currentEntitlement` devuelve `.notEntitled` tanto para revocado como para no verificado (`AppStoreProStore.swift:87-97`). Sin red, un fallo transitorio deja `isPro = false` hasta la siguiente respuesta. Arreglo (S): distinguir `revocationDate != nil` de "no verificado".

**Otros, nota:** `SetTimerIntent` lleva `inclusiveRange: (1, 360)` como literal (`SleepIntents.swift:221`) sin test que lo ate a `AccessPolicy.maxTimerMinutes`; `static var` en App Intents (`SleepIntents.swift:38-258`) que Swift 6 marcará.

## 4. Rendimiento, batería y estabilidad

### 4.1 Lo que está bien

- **DSP holgado.** Banco en el Mac (`swiftc -O`): silencio 16,1 ns por frame estéreo, rosa 25,8, lluvia 58,7, océano con Marea 88,8, seis capas con Marea 242,9 (1,17 % de un núcleo a 48 kHz), once capas 421,2. `RenderState` ocupa 2.464 bytes y `EngineCommand` 104. Estimación iPhone en núcleo de eficiencia: 3 % del presupuesto de un búfer de 512 frames con seis capas. Sin riesgo de desbordamiento.
- **Raster de la pintura en segundo plano.** 52 a 67 ms en el Mac por ventana de 402 × 240 pt a 3x (100 a 170 ms estimados en iPhone), en la cola `utility` con `dispatchPrecondition` en Debug (`PaintRasterizer.swift:88, 122`); 6,62 MiB retenidos; el arrastre no rasteriza hasta 0,35 s después de soltar (`PaintStore.swift:62`).
- **Pantalla apagada.** Las tres `TimelineView` (Horizonte, línea de agua, hoja de la Marea) se pausan con `scenePhase != .active`; Noche congela el Horizonte; con "Mantener encendida" solo cambia la hora por minuto. Ningún temporizador periódico corto en segundo plano.
- **Arranque en frío**, por lectura: lectura del llavero (1 a 5 ms), decodificación de `UserDefaults`, tres controladores; nada bloquea más de decenas de milisegundos. El primer Play construye el grafo (`buildGraph`, `SleepAudioEngine.swift:306`): 50 a 150 ms entre el toque y el primer frame.

### 4.2 Lo que falla

**A-16 · mayor · El tamaño del búfer de E/S no se fija ni se ha medido.** No se fija `preferredIOBufferDuration` en ningún sitio (`AudioSessionConfigurator.swift:13` deja `.playback` y `.default` sin opciones): el valor efectivo lo decide iOS y solo se lee en el aparato (`AVAudioSession.ioBufferDuration`). Estimación, no medida: con búfers de unos 10 ms serían 94 despertares del hilo de audio por segundo y 2,7 millones en ocho horas; con el valor por defecto que documenta Apple (del orden de 20 ms, 1.024 frames) la mitad. Una app de sueño no necesita latencia. Arreglo (S, condicionado): primer paso del protocolo de batería, leer `ioBufferDuration` en el iPhone la noche de D-14; después A/B con `setPreferredIOBufferDuration(0.085)` (4.096 frames) en `PROTOCOLO-BATERIA.md`; el cambio entra solo si la medida lo confirma. Efectos a vigilar: el Horizonte leería 12 valores por segundo (ya suavizados con τ 0,5 s); el epoch de la Marea llegaría con hasta 85 ms de retraso respecto al disco; el arrastre de nivel sumaría hasta 85 ms entre el dedo y el sonido. Hasta tener el A/B no se puede llamar a esto la medida de batería con mejor relación coste y efecto.

**A-17 · mayor · Reinicio de servicios con un solo intento** (`MixerModel.swift:2029-2042`): `invalidateGraph()`, pausa, `startSound(asked: false)`; si falla queda en pausa "y la página lo dice", que nadie ve con la pantalla apagada. Mismo vigilante que A-01.

**A-18 · menor · Lienzos de banda del tamaño completo** (`PaintRasterizer.swift:203-204`): podrían medir `bandRect.height + 2·feather` y ahorrar 1,7 MiB de pico por lienzo; pico transitorio actual unos 26,5 MiB por raster. El grano hace 2.412 `fill` de un píxel con un `CGColor` nuevo (`Pigment.swift:267`), 1 a 3 ms. Ambos S, entran con Pigmento 2.

**A-19 · menor · `liveOpacity` publicado a 20 Hz** aunque cambie menos de 1/256 (`PaintPulse.swift:43`): una transacción de Core Animation por tick con una textura de 3,3 MiB. `spokenGate` es un struct `@State` escrito en cada tick (`SoundLine.swift:97`); comprobar con `_printChanges` si invalida `SoundLine` entero. Arreglo (S): no publicar cambios menores que 1/256; devolver `Bool` y escribir solo cuando cambia la palabra.

**A-20 · menor · Sin `MXDiagnosticPayload`** (`PaintMetrics.swift:107`): un cuelgue nocturno no quedaría registrado. Solo si MetricKit se conserva en la beta.

**A-21 · mayor, condición de envío · Ninguna cifra de batería ni de arranque en el repo** (`ESTADO.md:774`). La medida de 20:00 a 21:00 es condición de envío (D-58, `PRUEBAS-EN-DISPOSITIVO.md` §11.1) y la noche entera con medida de energía también (D-14): sin ellas no hay 1.0, haga lo que haga la máquina. Plan de medidas en dispositivo: lectura de `ioBufferDuration`; noche solo de audio con y sin A-16; `xctrace` Time Profiler con seis capas y Marea (objetivo `AURemoteIO` < 5 % de un núcleo E); Allocations durante un cambio de mezcla (pico esperado 26 MiB, 13 MiB estables); App Launch sobre el `.ipa` de Release (objetivo < 500 ms); una noche con diagnósticos activados.

**Nota de producto:** la salida perdida (auriculares sin batería) pausa y ofrece el altavoz 20 min pero no reanuda sola en el altavoz (`MixerModel.swift:1820-1830`, decisión C49). Conviene decirlo en la ficha y en Noche al despertar.

## 5. Sonido y DSP

Medidas en `docs/design/direccion-2/medidas-sonido.md` (antes y después en la misma métrica) y láminas en `docs/design/direccion-2/laminas/sonido-*.png`. Audios para oír la diferencia en `docs/design/direccion-2/audio/`.

### 5.1 Lo que está bien

- **Motor limpio.** Ni un clic ni un escalón fuera del ancho de banda propio de cada señal (derivada máxima 0,70 en blanco, 0,03 en marrón, 0,55 en lluvia por las gotas); cero denormales, cero NaN, DC despreciable. La columna "clics/s" de `medidas-sonido.md` (ventanas de 2 ms que superan la mediana en 12 dB) da 0,85 en el marrón, 1,4 en la hoguera y 0,7 en el océano "antes": cuenta eventos de la propia textura, no defectos del motor; la definición está ahora al principio de ese fichero. `flushDenormal`, `softClip` y `clipUnit` hacen su trabajo (`Clip.swift:14-35`).
- **Arranque y pausa.** El arranque de 0,8 s llega a −3 dB entre 0,25 y 0,47 s; sobreimpulso ≤ 2 dB en ventanas de 250 ms. La pausa de 1,5 s llega a −20 dB a 1,2 s y a −60 dB a 1,47 s, y después cero exacto.
- **Rosa y marrón** son referencias correctas: −3,02 dB/octava con octavas planas a ±0,4 dB, y −5,93 dB/octava.
- **Trueno sin paso constante**: el calendario con hash entero (`ThunderTexture.swift:123-132`) no deja periodicidad en 10 minutos y ambos canales retumban a la vez.
- **Marea.** Ciclo medido de 10,0 s a 6 por minuto y 4,8 s a 12; modulación guiada sobre "Mar y viento" de 7,2 dB (p95−p5 de ventanas de 50 ms sobre el render de 300 s de `medidas-sonido.md`, a 6 por minuto); las cifras de 10,5 y 8,7 dB que circularon en borradores salían de otra ventana de análisis y no se usan; el disco y el agua comparten reloj (fase como contador de muestras).
- **Manto**: −5,7 dB medidos sobre un objetivo de −6; `SampleRamp` cuenta en muestras enteras y una rampa de 15 min es exacta.

### 5.2 Lo que falla

**A-22 · mayor · Toda la variación lenta son senos fijos.** Lluvia 0,045 Hz (`RainTexture.swift:67, 77`), arroyo 0,07 (`BrookTexture.swift:34, 43`), hoguera 0,13 y 0,31 (`CampfireTexture.swift:41-42, 52`), océano 0,075 y 0,047 (`OceanTexture.swift:40-41`), viento 0,05 y 0,13 (`WindTexture.swift:32-33`), ventilador 0,11 y 0,23 (`FanTexture.swift:35-36`), cabina 0,04 y 1,05 (`CabinTexture.swift:37-39`). Envolventes RMS de 600 s: picos de autocorrelación 0,91 a 22,3 s (lluvia), 0,93 a 14,4 s (arroyo), 0,87 a 22,6 s (hoguera), 0,86 a 40 s (océano), 0,87 a 39 s (viento), 0,72 a 9 s (ventilador). Un seno de 0,07 Hz sobre el nivel es un metrónomo de 14 s. En "Marrón y hoguera" la banda bajo 300 Hz pulsa 4 dB (p95−p5) a 0,13 y 0,32 Hz. Sin variación de minutos ni de horas. Arreglo (M): modulador estocástico común (paseo aleatorio filtrado con τ de 5 a 90 s, actualizado cada 64 muestras, POD, con semilla propia), turbulencia rápida de poca amplitud donde toque, formas asimétricas en ráfaga y ola; retirar los senos de nivel. En el prototipo, las once envolventes de 300 s no tienen ningún pico tras el tiempo de decorrelación, que pasa de 1 a 5 s a 16 a 84 s en seis de las siete texturas con seno; el océano se queda en 3,4 s porque las olas son eventos, y rosa (1,9 s), trueno (4,0 s) y marrón (0,1 s) no tenían seno que quitar.

**A-23 · mayor · La lluvia es un siseo plano con un agujero.** Pendiente +1,47 dB/octava, centroide 12.153 Hz, 8 a 20 kHz a +10/+12 dB respecto a 1 kHz (siseo blanco con paso alto de un polo a 1,3 kHz, `RainTexture.swift:65, 82`), agujero de 13 dB centrado en 800 Hz; gotas con Q 4 a 1,4-5,6 kHz que suenan a "ping" (`:15, :25`) y cada una al 100 % en un oído (el campo `pan` de `DropVoice`, `:12`, nunca se usa). Es la textura gratis más usada y la que más se cita en reseñas ("too high-pitched", N-04). Arreglo (M): paso bajo de 2.º orden a 6,5 kHz sobre el siseo, banda de repiqueteo 400-1500 Hz, cuerpo < 500 Hz compartido, gotas con dos resonancias (1,2-4 kHz Q 2,3 más golpe 300-900 Hz) y posición estéreo, gota gorda ocasional, intensidad por paseo aleatorio τ 50 s. Después (prototipo): centroide 4.156 Hz, octavas de 500 Hz a 8 kHz continuas entre −11,0 y −6,4 dB, correlación bajo 200 Hz 0,99, decorrelación 27 s sin picos. Audio: `audio/textura-rain-antes-despues.m4a` y `audio/casa-rosa-y-lluvia-antes-despues-60s.m4a`.

**A-24 · mayor · Estéreo sin intención.** Correlación L/R ≈ 0 en las once texturas y las cuatro mezclas, también bajo 200 Hz (marrón 0,011, océano 0,029, trueno 0,044, hoguera −0,005); lado/centro 0 dB en todas. Causa: semillas por canal (`RenderState.swift:154-155`) y `left.mix` / `right.mix` independientes (`:225-226`). Los graves de una fuente única suenan dentro de la cabeza y cada evento está al 100 % en un oído. Arreglo (M, estructural): texturas estéreo (`next(ctx) -> Stereo`), graves compartidos bajo 110-150 Hz con potencia conservada, capa de eventos renderizada una vez y situada con paneo de potencia constante. Después: 0,65 a 0,98 bajo 200 Hz con el resto del espectro a 0.

**A-25 · mayor · El trueno no es lejano ni escaso.** Huecos de 4,5 a 12,5 s (`ThunderTexture.swift:113-115`), primer retumbo a 0,7 s (`:19`), cola τ 2,6 s (`:68`); el rumor está sobre pico −15 dB el 49 % del tiempo y nunca baja de pico −25 dB; la cama de lluvia es lo más alto del espectro (+5 dB a 8-20 kHz, `:97`): en el altavoz del iPhone solo queda siseo. Choca con N-06. Arreglo (L): huecos de 20 a 75 s con distancia de tormenta por noche; retumbo de 3 a 4 sub-rollos repartidos en 0-4 s; paso bajo que baja de 220 a 60 Hz durante el rollo; cuerpo 150-400 Hz; cama oscura (techo 5 kHz); densidad que baja con el Manto. Después: centroide 1.301 Hz (antes 9.390), octava de 8 kHz a −19 dB. Lo que empeora y hay que decir: el prototipo sube la cresta de 15,0 a 18,4 dB, el p95−p5 de 50 ms de 4,2 a 14,6 dB y el pico de −5,0 a −1,5 dBFS, y la columna "clics/s" pasa de 0,1 a 27,6 (`medidas-sonido.md`, fila thunder), la cifra más alta de la tabla. El argumento del propio informe sobre el mar (los valles desaparecen y las crestas despiertan) vale aquí más que en ningún sitio; la métrica de clics, además, con huecos largos cuenta la cama como clics, y el render medido lleva los huecos comprimidos ×0,25. Antes de T5: medir el trueno con los huecos reales (20 a 75 s, render de 300 s) y al volumen de dormir (maestro −40 dB(A)); aceptación: rollo ≤ 10 dB sobre la cama (6 con `settle = 1`), cresta ≤ 14 dB, clics/s ≤ antes y un test de derivada máxima como el que ya guarda el motor. Audio: `audio/textura-thunder-antes-despues.m4a` (en el "después" los huecos están comprimidos ×0,25 para que quepan dos rollos en 20 s).

**A-26 · mayor · Sonoridad desigual.** A igual posición del control: ventilador −16,3 dB(A), blanco −17,5, rosa −18,6, viento −20,1, lluvia y arroyo −21,0, océano −21,7, hoguera −23,1, cabina −24,0, trueno −25,3, marrón −27,4: 11 dB(A) de dispersión y 9,4 LU. Las mezclas de la casa difieren 6 dB entre sí (Marrón y hoguera −31,5 dB(A), Rosa y lluvia −25,3). El test que guarda el nivel (`DSPGeneratorTests.swift:79-82`) admite una ventana de RMS de 9 dB. Arreglo (S): objetivo −21 dB(A) ±1,5 al 100 % con pico ≤ −1 dBFS y trims estáticos (blanco −2,4 a −3,5, rosa −2,1, ventilador −4,7 a −5, cabina +3, trueno +4 en el cuerpo, marrón limitado por pico); test con ventana de ±1,5 dB(A) (el filtro A son tres biquads); recetas de la casa reajustadas a −25 ±1 dB(A). Después: 1,8 dB(A) de dispersión en nueve texturas.

**A-27 · mayor · El periodo real no es 24 h 51 min.** Las texturas consumen de 2 a 6 extracciones por muestra: océano repite a las 12 h 26 min, trueno 8 h 17 min, hoguera y arroyo 6 h 13 min y la lluvia a las 4 h 8 min 33 s, dos veces por noche con la misma secuencia de gotas. Los dos canales leen la misma secuencia desfasada (blanco: 69,6 min; trueno: 8,7 min). No se oye, pero `docs/store/ficha-es.md:31` y `ficha-en.md:39` afirman la cifra del blanco. Arreglo (S): `xoshiro256**` (cuatro `UInt64`, POD, periodo 2^256 − 1) con `jump()` por textura y canal y sal por arranque elegida en el hilo principal junto al calendario del trueno; vectores de referencia y 24 flujos de dos millones de salidas sin una palabra común ya comprobados (`direccion-2/generador-prueba.txt`); corregir fichas y `capas.nota`; test de periodo y de autocorrelación en CI (N-05). Los tests de determinismo cambian de valores esperados.

**A-28 · mayor · El fundido final es lineal en amplitud.** `SampleRamp.advance` con `FadeShape.smooth`, que es `t·t·(3 − 2t)` sobre la amplitud (`SampleRamp.swift:88-98`, `FadeCurve.swift:5-12` define `FadeShape`, `TimerChoice.swift:106-109`): calculado sobre la curva, baja 3,8 dB en el primer 40 %, está a −15,1 dB al 73 % y a −19,7 dB al 80 %, y recorre de ahí al silencio en el último 20 %. En 15 minutos: −3,8 dB a los 6 min, −9,1 a los 9, −19,7 a los 12 y los últimos 3 minutos se llevan el resto. Arreglo (S): `FadeShape.decibel` (recta en dB de 0 a −50 y a cero en el último 2 %) para "Hasta dormirme" y Madrugada; arranque y pausa se quedan.

**A-29 · mayor · La hoguera es una sartén.** 7 a 10 chasquidos por segundo (tres voces con huecos medios 0,28/0,36/0,5 s, `CampfireTexture.swift:61-70`), parpadeo sinusoidal de 3,2 y 7,7 s con 11,4 dB de oscilación, chasquidos al 100 % en un oído, sin cama de brasas. Arreglo (M): parpadeo por tres derivas (τ 3 s, llamarada τ 25 s, turbulencia τ 0,4 s), 2,2 chasquidos por segundo con sonoridad de cola pesada y estallido grave raro, cama de brasas 1,8-6 kHz a −30 dB, posición por chasquido, densidad a la mitad con la noche asentada. Después: cresta 13,0 → 10,8 dB, p95−p5 8,6 → 6,1 dB, decorrelación 22 s sin picos. Audio: `audio/textura-campfire-antes-despues.m4a` y `audio/casa-marron-y-hoguera-antes-despues-60s.m4a`.

**A-30 · mayor · El océano son dos senos y 13 dB de vaivén.** Senos de 13,3 y 21,3 s (`OceanTexture.swift:40-41`), valle del rumor a 0,22 del pico (`:68`): 15,8 dB p99−p1 en 10 min, LRA 14,6 LU; al volumen de dormir los valles desaparecen y las crestas despiertan; un mar por oído; la retirada de la Marea apenas se nota porque la ola natural tiene la misma amplitud que la guiada. Arreglo (M): planificador de olas (llegadas gamma de media 12 s, altura 0,55-1, subida 2,5-4,5 s, retirada 4-7 s), rotura de clara a oscura (paso bajo de 5,4 a 1,4 kHz al retirarse), lado alterno con 150 ms de retraso, rumor compartido, suelo 0,4 (−8 dB); el `blend` con la Marea se mantiene (`:61-63`). Después: p95−p5 14,4 → 7,3 dB, centroide 3.206 → 432 Hz, correlación bajo 200 Hz 0,90, ningún pico en 300 s. Audio: `audio/textura-ocean-antes-despues.m4a`.

**A-31 · mayor · Cambiar de mezcla es un corte.** El único suavizado de ganancias es `gainCoefficient` de 20 ms (`RenderState.swift:170, 220`); no hay rampa por capa en `EngineCommand.swift` (33 líneas: `gains` entra sin duración). Ya anotado en `ESTADO.md:292, 330`. Arreglo (M): `SampleRamp` por capa con forma de potencia constante y `gainRampSamples` en `EngineCommand` (regla 4.9: struct, `RenderState`, `CommandDesk`, test de desgarro); 20 ms para el dedo, 1,5 s para cargar mezcla y Madrugada. Medido: el salto entre ventanas de 50 ms baja de 6,3 a 4,1 dB. Audio: `audio/cambio-de-mezcla-20ms-luego-1500ms.m4a`.

**A-32 · menor · Ventilador.** Zumbido de 58 Hz como seno puro más 2.º armónico, +12,3 dB sobre el espectro suavizado (`FanTexture.swift:33, 53`), techo duro a 4-5 kHz con el aire reapareciendo a 16 kHz (`:51`), el más alto en dB(A). Arreglo (S): par desafinado 58 y 58,3 Hz por rotación compleja, aire 4-12 kHz a −19 dB, flutter con jitter, trim −5 dB. Después: 22 ns por muestra frente a 64,8.

**A-33 · menor · Arroyo y cabina.** Arroyo: nada sobre 2 kHz, agujero de 10 dB a 500 Hz, banda de 900 Hz que zumba (`BrookTexture.swift:32-34, 43-45`). Cabina: −10 dB/octava, parciales fijos 74/148/222 Hz con +4,6 dB tonal, pulso de 1,05 Hz (`CabinTexture.swift:33-39, 55-57`). Arreglo (M): tres bandas de flujo con cutoffs en deriva y burbujas con glissando ascendente; siseo de ventilación 1-8 kHz a −20 dB y parciales con desafinación lenta.

**A-34 · menor · Ley lineal de los controles.** `currentGains()` manda el valor tal cual (`MixerModel.swift:2047-2058`); el eje de Noche igual (`:832-844`; `unitGain` en `RenderState.swift:329-333` no tiene suelo: el mínimo 0,05 = −26 dB es `MixerModel.minimumSessionLevel`, `MixerModel.swift:74`). La mitad del recorrido es −6 dB y todo lo que pasa entre −12 y −30 dB cabe en el 25 % inferior. Arreglo (S maestro, M capas por los datos guardados: formato v3 en `MixCodec.swift:139-143` y recetas de `HouseMix.swift:30-44`): ley en dB fuera del hilo de audio; remapear una vez las mezclas guardadas. Por el remapeo va en T2, no en T1.

**A-35 · menor · Blanco y marrón.** Blanco plano hasta 24 kHz: la octava de 16 kHz lleva la mitad de la energía (`WhiteNoise.swift:6, 13`), LUFS −7,7, áspero en auriculares. Marrón con el 18 % de la energía bajo 45 Hz (`BrownNoise.swift:8-10`), pico −1,8 dBFS. Arreglo (S): estante sobre 6,5 kHz y trim en el blanco; paso alto de un polo a 28 Hz en el marrón.

**A-36 · menor · Manto y maestro comparten rampa** (`RenderState.swift:98, 212-216`): un arrastre en Noche durante el minuto de bajada la termina en 50 ms. Viento con ráfaga simétrica y agujero de 20 dB entre 4 y 8 kHz (`WindTexture.swift:32-33, 44, 48`). Arreglo (S): segunda rampa `blanketRamp` multiplicada al maestro; ráfaga asimétrica y aire proporcional a ráfaga².

**A-37 · menor · Marea.** A 12 por minuto el ciclo de 5 s con 8,7 dB sobre el océano es brusco al empezar el Descenso. Arreglo (S, fuera del hilo de audio): peso que empieza en 0,6 y sube a 1 en el primer minuto; retirada en dos rampas (`bedDepth` de 0,4 a 0,2 y después `weight`). La curva asimétrica del prototipo (cima 0,04, espiración elevada a 1,6) no cambia nada medible (`medidas-sonido.md`: subida 0,395 → 0,355 del ciclo, bajada 0,355 → 0,335, p95−p5 7,2 → 7,3 dB, autocorrelación idéntica): o se hace de verdad (exhalar ≥ 0,55 del ciclo, cima 0,08) y se enseña la diferencia, o no entra.

## 6. Interfaz visual y movimiento

### 6.1 Lo que está bien

- **Disciplina de tokens.** Ni un hex fuera de `Ink`, ni un radio propio, ni una sombra exterior, ni un icono fuera de la barra en los 119 estados; una sola escala tipográfica; el título de todas las hojas a la misma cota. Inglés sin desviaciones de maqueta; AX3 aguanta con tres roturas pequeñas.
- **Noche** es lo mejor de la app: hairline a un tercio, hora de 72 pt en `texto-noche`, estado, "+15 min": jerarquía y aire impecables (`nightEnter.png`, `storeNight.png`).
- **El arrastre de nivel** es lo mejor en movimiento: respuesta 1:1, la línea se enciende en 150 ms y se apaga en 200 ms (`LevelRule.swift:172-173`, `Motion.swift:11-14`); el Horizonte nace de la hairline con la ganancia en 800 ms (`SoundLine.swift:155-170`); la línea de agua es el único movimiento de posición y es continuo (100 pt en 3,6 s, salto máximo 7 px por fotograma a 30 fps).
- **Pantalla apagada**: `SoundLine` pausa su `TimelineView` con hoja, Noche o escena inactiva y se duerme cuando el RMS cae a cero (`SoundLine.swift:54, 104-113`). Cumple 03 §3.7.

### 6.2 Lo que falla (pintura y pantallas)

**A-38 · bloqueante estético · La ventana pintada es un rectángulo con dos cortes.** Perfil de luminancia por filas en `playingTwo.png`: la tira de reserva del Horizonte (y = 280 a 304, velo 80 %) atraviesa la pintura como una cinta oscura de 24 pt (25 → 0,7 al entrar, 1 → 27 al salir); la reserva de las filas (96 %) corta otra vez en y = 320 (16,7 → 0). El salto que una versión anterior de este informe situaba en y = 152 (0 → 29 en 2 pt) es la línea de estado "Sonando · se funde a las 12:45" (filas 152 a 160: 0 → 15,3 → 20,3 → 0), no la pintura: la ventana del código va de hz − 120 a hz + 120 (172 a 412 pt, `PaintScene.swift:12, 46-49`) y entre 165 y 279 pt el salto máximo entre filas es 7,7/255; el borde alto entra con rampa de 20 pt bajo el texto (`PaintVeil.textRamp`). Lámina: `direccion-2/laminas/ui-ventana-tres-cortes.png` (la línea de estado arriba, los dos cortes en la franja y bajo ella). Causa: `PaintScene.swift:45-51` centra el Horizonte en la ventana y la banda plena de 120 pt termina 20 pt bajo él, así que la caída de densidad (`falloff` 120, `edgeDensity` 0,25, `:20-22`) solo actúa hacia abajo; el velo es lineal (`PaintVeil.swift:61-66`, `eased`; las constantes en `:32-34`); hay dos reservas (`PaintWindow.halo` y `PaintVeil.reserve`). Con la Marea guiando (`tide.png`) la pintura queda como un bloque bajo la línea de agua con 24 pt de negro encima. Arreglo (M, solo `PaintScene` y `PaintVeil`): ventana de `hz − 170` a `hz + 40`, disolución por máscara en los 70 pt de arriba y los 34 de abajo, velo con curva cuadrática de 0,30 a 0,92, una sola reserva (el halo de 3 pt de `SoundLine`). Aceptación: ningún salto > 8/255 entre filas vecinas fuera del Horizonte, medido sobre la ventana real (172 a 320 pt, hasta la reserva de las filas); renders de Pigmento 2: 0,2 a 6,8.

**A-39 · mayor · La pintura no nace: aparece.** Vídeo de Play: luminancia de la banda 16,5 en reposo, 31,6 un décimo de segundo después del toque, 33,7 a los 2 s; el 88 % del salto ocurre en 0,1 s. Lámina: `direccion-2/laminas/movimiento-play-nacimiento.png`. Causa: `PageView.swift:631-640` anima `paintOpacity` cuando se pide el raster, pero el raster llega después en segundo plano y `PaintStore.swift:83` lo publica sin transición; `PaintWindow.swift:85-91` lo inserta con la opacidad ya en destino. Al cambiar de mezcla: 33,5 → 28,2 → 42,2 en 200 ms. Arreglo (S): arrancar la opacidad en `onChange(of: paintStore.raster)` y `.transition(.opacity)` en la `Image`; prueba: el perfil de luminancia debe subir durante ≥ 15 fotogramas a 10 fps.

**A-40 · mayor · Los motivos se leen como figura a 1:1.** Lluvia a 72° (`Pigment.swift:177`) de 60 a 120 pt sobre dabs rosas: hierba alta y pétalos; hoguera con un 30 % de lenguas negras: fuego dibujado con siluetas, lo que 12 §2.1.2 prohíbe; marrón corto y grueso: virutas; viento sobre mar: rayones. `scripts/paint/README.md` lo admite ("a 1:1 las lenguas se volvían briznas y el campo marrón, grava") y pinta las piezas de tienda 2,5 veces más cerca; la app no aplica ese zoom. Capturas: `playingTwo.png`, `windowBrownFire.png`, `windowWall.png`, `windowSeaWind.png`; lámina `direccion-2/laminas/pigmento2-antes-despues.png` (filas "antes"). La prueba de ojo de 12 §7 fase 0 daría hoy "hierba", "fuego", "virutas". Arreglo (L, Pigmento 2): foco y vacío, tres planos, un gesto por textura, cinco tintas.

**A-41 · mayor · Las bandas de la casa son un tótem de cuatro sellos.** Cuatro piezas de 64 pt a sangre pegadas sin aire (la fila mide 72, la banda se recorta a 72, la siguiente empieza en el píxel siguiente, `MixesSheet.swift:128-139`; `HousePaint.swift:24-34`). La hairline y el texto de la casa empiezan en x = 84 (`MixesSheet.swift:439`) y los de "Tuyas" en x = 20: dos columnas en la misma lista. Lámina: `direccion-2/laminas/ui-bandas-mezclas-actuales.png`. Arreglo (M): canal de 8 pt de `hoja` entre bandas y una sola columna de texto (T1); bandas recortadas de la misma composición alrededor del foco en vez de una receta aparte (T4, `direccion-2/laminas/pigmento2-bandas-mezclas.png`).

**A-42 · mayor · Las reglas de Capas parecen un indicador de scroll.** Columna de 4 × 56 pt hecha de 8 a 10 toques apilados en el margen izquierdo (`LevelRule.swift:164-174`, `LayersSheet.swift:17-21`): a tamaño real es una raya gris que se confunde con la barra de desplazamiento del sistema; ni colorea la fila ni se lee como pintura. Arreglo (S, con decisión del dueño: D-58 puso las reglas en 1.0): quitarlas, o convertirlas en una marca de 2 pt al final de la hairline de la fila, bajo `PaintPolicy.phase` como la ventana (de noche no hay marca). Nunca teñir la línea de nivel: seis capas sonando serían seis líneas de seis tintas más el Índice bajo el dedo, contra "un único elemento de color por pantalla" (AGENTS §5.9) y contra `lenguaje-pictorico.md` §1 (ninguna tinta pasa a glifos ni a controles). Una versión anterior de este informe proponía teñir la línea; queda retirada.

**A-43 · mayor · La página en reposo es un vacío de 212 pt.** En `rest.png` la línea de estado termina en y = 129, la hairline del Horizonte está en y = 292 y la primera fila empieza en y = 341; la hairline `trazo` (1,47:1 sobre negro) casi no se ve. Es la primera pantalla que ve quien instala (`restFree`). Código: `PageView.swift:114-116`, `SoundLine.swift:5-7`. Arreglo: (S, T1) Horizonte en reposo a `texto3` 1 pt; (decisión del dueño, T4) ventana seca a opacidad 0,3 también en reposo de día con una mezcla cargada, como ya ocurre en pausa (`windowPaused.png`), contra la letra de 12 §2.4.

**A-44 · mayor · La hoja del Temporizador cambia de altura según el estado.** `.medium` en reposo y `.large` sonando con la mitad inferior vacía (`timerRest.png` frente a `timerAsleep.png`; `TimerSheet.swift:54, 125`); además salta de detent al tocar la fila del control (`:113, 219`). Arreglo (S): `.medium` único, el detent que 03 §4.10 fija para el Temporizador, con un control compacto (lista de duraciones en vez de la rueda de 216 pt del sistema, que con cabecera y tres modos no cabe en 352 pt) y `.large` solo como reserva de accesibilidad desde `.xLarge`; si se prefiere la rueda, hay que pedir la revisión de 03 §4.10.

**A-45 · mayor · La hoja de Marea en reposo es una hoja vacía con una hairline.** Banda de 136 pt con una línea abajo y 96 pt más de gris hasta el párrafo (`tideRest.png`); guiando, la línea viaja sola en 120 pt de nada (`tideGuiding.png`). Código: `TideSheet.swift:118-135`, `TideLine.swift`. Arreglo (M): de día la banda se pinta con la ventana de la mezcla y la línea lleva su reserva (`PaintVeil.waterReserve` ya existe, `PaintVeil.swift:40-41`); de noche, masa `grafito` bajo la línea hasta la bajamar; marcas de margen a margen.

**A-46 · mayor · Lo que no se mueve.** Entre los fotogramas 60 y 177 del vídeo de Play la luminancia de la banda no se mueve de 33,7: la capa viva (18 % de los trazos entre 0,45 y 0,85) se promedia a nada. Con la Marea guiando solo respira la línea de 2 pt y un desplazamiento de ±6 pt tapado por el bloque (A-38). Arreglo (M): un solo parámetro que respira, la opacidad de la capa viva, por el RMS cuando suena y por la respiración (0,45 en bajamar, 0,85 en pleamar) mientras la Marea guía; sin modulación del velo ni del halo, para que la ventana tenga un foco y cada toque produzca una sola cosa (documento 13 §2.6); nacimiento de 2 s y secado de 3 s que se vean. Ficheros: `PaintPulse.swift:40-60`, `PaintBreath.swift`, `SoundLine.swift`.

**A-47 · menor · Entrar en Noche es una doble exposición.** `NightCover.swift:40-47` funde Noche sobre la página en 2 s mientras `PageView.swift:198` funde la página a su tinta nocturna: durante un segundo largo el reloj de 72 pt se lee encima de las filas de capas y la pintura sigue al 50 % (`direccion-2/laminas/movimiento-noche-entrada.png`). La barra de estado desaparece en el primer fotograma de la entrada y reaparece con Noche aún al 100 % (`PageView.swift:205-206`). Arreglo (S-M): tres fases ordenadas (el color se apaga 0 → 600 ms, la página se apaga de abajo arriba 300 → 1300, la noche emerge 1100 → 2000); la barra al final de la entrada.

**A-48 · menor · Capas de noche enciende la pantalla.** Hoja entera `#1C1C1E` sobre la página nocturna (`nightLayers.png`); `SheetStyle.swift:9-11` contradice 03 §4.10 (Capas es la única hoja sobre negro); anotado en `ESTADO.md:139`. Pero D-31 (`DECISIONES.md:74`, "Se queda `hoja`"), C-30 (`:119`) y AGENTS §5.9 ("nunca negro sobre negro") decidieron lo contrario después de 03. Arreglo: decisión del dueño (documento 13 §8), no paquete de T1; si la toma, `GrafitoSheet(surface: .black)` para Capas siempre (S).

**A-49 · menor · "Lo que no hay" se abre con el chevron del sistema en un botón de vidrio** (`settingsNotHere.png`; `SettingsSheet.swift:69, 117, 356-385`): el único control con fondo propio y chevron de toda la app. D-30 (`DECISIONES.md:73`) lo dejó así ("Se queda el del sistema") a falta de mirarlo en el iPhone: proponer otra cosa la reabre. Arreglo (S): texto desplegado dentro de Ajustes (siete líneas caben en los 400 pt vacíos) o vuelta en palabra. Va con A-74, que toca la misma página.

**A-50 · menor · AX3, tres roturas.** La marca de verificación cae sola a una tercera línea (`es-ax3/timerAsleep.png`, `EditorialRow.swift:62-70`); "Empezar la prueba · 7 noches" se parte y "Comprar" no (`es-ax3/proOffer.png`); la última banda de Mezclas queda cortada por la barra. S cada una.

**A-51 · menor · Texto fantasma en la pausa escenificada.** "En pausa" superpuesto a "se funde a las 12:45" al 30 % en `windowPaused.png`; no se reproduce con el dedo. `contentTransition(.opacity)` en `words(_:)` (`PageView.swift:1003-1006`) deja el fotograma antiguo. Arreglo (S): `.id(text)` con `.transition(.opacity)`.

**A-52 · menor · El Horizonte de Noche no respira.** `SoundLineMark(rms: 0, …)` fijo aunque suene (`NightScreen.swift:78`); 03 §3.7 lo congela con `isLuminanceReduced`, no con la pantalla encendida. Arreglo (S): línea de 1 pt a 4 Hz con τ 1,5 s.

**A-53 · menor · Nombres del escenario en español en las capturas inglesas** ("Hotel", "Ventilador y lluvia", `PageStage`; `en-large/mixes.png`). S.

Menores vistos y no desarrollados: error sin afordancia (`PageView.swift:934-949`), alertas del sistema con cápsulas en Mezclas, ruedas recortadas en Temporizador, Madrugada en pausa sin estado, hoja Pro con nueve estilos, Toggle de Marea como única cápsula (`GrafitoToggle.swift:71`), icono de un solo gris.

### 6.3 Lo que falla (movimiento)

**A-67 · mayor · El Disco viaja 830 pt cada vez que se abre una hoja.** Cada hoja grande trae su propia `PageBar` (`MixesSheet.swift:155`, `LayersSheet.swift:98`) y la página tiene la suya en `safeAreaInset` (`PageView.swift:166-172`): durante los 450 ms del gesto hay dos Discos y el Play, "el único elemento con volumen", es lo que más se mueve de la app. Contradice "nada cambia de posición" (03 §3.7, AGENTS §5.9). Arreglo realizable (S): quitar el `PlayDisc` de las barras de Mezclas y Capas (solo palabras), para que el Disco exista una sola vez y no viaje. Lo que no vale: un detent de `maxDetentValue − PageBar.height` no descubre la barra, descubre la parte alta de la página, porque las hojas del sistema nacen del borde inferior y la barra es `safeAreaInset(edge: .bottom)` (`PageView.swift:166-172`); `presentationBackgroundInteraction` no mueve el origen. Una "barra única" siempre visible exige un panel propio en la página en vez de una hoja del sistema, contradice 03 §4.10 y es decisión del dueño (M-L).

**A-68 · mayor · El cambio de mezcla ocurre tapado y en seco.** La hoja Mezclas no se cierra al elegir (el vídeo la muestra arriba de 14,8 a 18,0 s), el nombre cambia con `contentTransition` (`PageView.swift:437-438`), las filas se sustituyen sin transición (`:536-547`, `ForEach` sin `.transition`) y el raster se corta detrás de la hoja. Arreglo: (S, T1) la hoja baja sola 300 ms después de elegir y las filas y el nombre cambian con 250 ms de fundido cuando la hoja ya ha bajado; (M, T2) cruce de 1,5 s de sonido (A-31) y de pintura (dos rasters superpuestos con la misma curva).

**A-69 · menor · Salir de Noche no se ve mientras se hace.** La pulsación de 0,6 s (`Grid.swift:49`, `NightLogic.swift:258`, `FullScreenControl.swift:174-215`) no dibuja nada durante la espera; la háptica de 03 §3.8 no existe y `MotionGate.allows` la prohíbe de noche, correctamente. Arreglo (S): mientras el dedo está quieto, el contenido de Noche baja de 1 a 0,4 de opacidad en los 600 ms; si se suelta antes, vuelve en 200 ms; la vuelta se dispara al cumplirse los 600 ms, no al levantar, para que la atenuación no choque con `longestPress` (A-54).

**A-70 · menor · El relevo del Horizonte a la línea de agua parpadea.** `PageView.swift:1244, 1273` cruzan por opacidad dos líneas coincidentes: la luminosidad de la línea cae de 163 a 96 y vuelve a 189 en 0,3 s. Arreglo (S-M): una sola línea que cambia de modo.

**A-71 · menor · La Marea mueve la línea y poco más.** La capa viva sigue el RMS, no la respiración (`PaintBreath.swift:35`, `PaintPulse.swift:52-58`). Ver A-46.

**A-72 · menor · El arranque en frío es un corte**: pantalla negra, un fotograma a media opacidad y la página entera en 250 ms, el título igual que la hairline. Arreglo (S): hairline y nombre primero, lo demás 150 ms después.

**A-73 · menor · El título pasa a "Esta noche" en el primer milímetro del arrastre** (vídeo de arrastre, 13,6 s): un cambio en la cabecera mientras el dedo está abajo. Arreglo (S): `PageTitle.text` lee un `levelsAtRest` escrito al soltar.

## 7. Navegación y usabilidad

Mapa leído del código: una sola pila de presentación (`@State sheet: PageSheet?`, `PageView.swift:56`, cinco casos en `:768-786`), dos capas por opacidad (Noche y Madrugada en `NightCover`) y la hoja Pro con su propio binding. Profundidad máxima: página → Mezclas → Ajustes → "Lo que no hay" (3, con dos saltos hoja a hoja). Lo que está bien y hay que conservar: una sola hoja a la vez; Noche siempre arranca el sonido; las mezclas de la casa cargan recortadas sin vender; Restaurar de noche en Ajustes; el botón de VoiceOver de vuelta en Noche; "Ahora no" siempre visible en Pro. Recuento sobre once tareas de un usuario nuevo: 4 callejones y 6 puntos de duda. Maquetas: `docs/design/direccion-2/navegacion.html`.

**A-54 · bloqueante · Noche no tiene salida visible.** La pista "Mantén pulsado para volver" dura 4 s y solo la primera vez (`BedtimeScreenPolicy.swift:54`, `introDuration = 4`; 07 §2 pedía 10 s; `nightIntroDidShow`, `MixerModel.swift:1350-1354`); después, nada (`nightEnded.png`). La salida es una pulsación de 0,6 a 2 s (`NightLogic.swift:236-258`; `NightTouch.longestPress = 2`, `:258-260`, descarta contactos largos, la mejilla); más de 2 s no hace nada, y quien espera una confirmación visible supera los 2 s; un toque corto pausa el sonido (`FullScreenControl.swift:6-8, 212-214`). La anatomía (pantalla-botón, pulsación larga = volver) la fijó C47: añadir una salida visible la modifica y hay que decirlo. El botón de vuelta solo existe para VoiceOver (`NightScreen.swift:219-231`). Arreglo (S): fila fija "Volver" bajo "+15 min" (cadena `ax.accion.volver` ya existe), atenuada con el resto a los 60 s (C46); pulsación larga como atajo, disparada al cumplirse los 600 ms con el dedo quieto, sin esperar al levantar, o `longestPress` más largo; intro de 10 s con "Toca para pausar"; C47 citada como modificada en `NAVEGACION.md`.

**A-55 · mayor · La página nocturna solo se abandona tocando el nombre** (`PageView.swift:443-446`, decisión C40): el mismo elemento es menú de pulsación larga de día y botón de un toque de noche; nada visible lo dice. Arreglo (S): acción de texto "Día" en la línea de la cabecera, vacía de noche porque no se vende.

**A-56 · mayor · Ajustes vive en la última fila de Mezclas** (`MixesSheet.swift:218-241`, `PageView.swift:722-724`), en tinta secundaria, la misma del estado "Apagado": se lee como texto apagado; al cerrar Ajustes se vuelve a la página, no a Mezclas. Arreglo (S): "Ajustes" en la página, pero no como fila: con tres filas sonando en 874 pt el contenido termina en 872 (341 + 3 × 72 + 56 + 32 + 72 + 72 + 49 + 34; `Grid.swift:6, 9-11`, `PageLogic.swift:72-76`, `PageView.swift:113-156`) y una fila de 56 pt haría desplazar la página en todo iPhone o bajaría la capacidad de 3 a 2 contra C07. Opciones: acción de texto "Ajustes" en la línea de la cabecera junto a la palabra de la prueba (esa línea siempre existe), o como valor de la fila Temporizador; comprobar en 667 pt. Quitar `onSettings` de `MixesSheet`.

**A-57 · mayor · Las filas que abren no se distinguen de las que ajustan.** `EditorialRow.swift:3-9` ("No icon, no chevron"); en `rest.png` "Todas las capas", "Marea" y "Temporizador" son idénticas a "Lluvia · sobre el tejado", que se arrastra; `TideRow` mezcla palabras que abren y un toggle que enciende (`PageView.swift:1056-1110`); las acciones de texto solo se subrayan con "Formas de botón" (`TextAction.swift:32`). Arreglo (S-M), sin iconos: toda fila que abre lleva siempre un valor a la derecha ("Todas las capas · 2 de 11", cifras del código), toda fila que se ajusta lleva la línea de nivel; toda acción de texto lleva la hairline debajo; el toggle de Marea pasa a su hoja.

**A-58 · mayor · Una fila de nivel no responde al toque y no enseña que se arrastra** (`LevelTouchSurface.swift:17-20`; el tip del "segundo arrastre" de 03 §4.12 no existe: sin `TipKit` en `SleepNoise/`). Arreglo (M, con decisión): en instalación nueva la primera fila en silencio dice "desliza para sonar" en el lugar del valor hasta el primer arrastre, solo dentro de la ventana de día (es un tip y AGENTS §5.1 los veta de 21:00 a 07:00: condicionado a `NightWindow`, con el caso en su test); un toque en una fila en silencio la enciende a `defaultLevel`.

**A-59 · mayor · Madrugada no tiene entrada desde la página** (`NightScreen.swift:191-193` y el intent, `SleepIntents.swift:248`). Quien se despierta y ve la página no tiene camino. D-33 (`DECISIONES.md:76`) lo dejó "como está; Madrugada por Atajo" a falta de la noche real: proponer la entrada la reabre. Arreglo (M): de 00:00 a 06:00 (la ventana que C27 fija para el widget) con la mezcla en silencio, la segunda línea del estado ofrece "Madrugada · 20 min" como ya hace "Seguir por el altavoz" (`PageView.swift:974-980`).

**A-60 · mayor · Capas y Mezclas se parecen y saltan entre sí.** Mismo fondo `hoja`, cabecera, barra y filas; desde Capas, "Mezclas" en la barra sustituye la hoja (`PageView.swift:697`). Arreglo (S): "Capas · 2 de 6" en el título y barra de Capas sin "Mezclas" (`onMixes: nil`, `PageBar.swift:14`). El fondo negro de Capas lo decidió en contra D-31 (A-48): va al dueño, no a T1.

**A-61 · mayor · Ninguna hoja tiene control de cierre** (`SheetStyle.swift:3-7`, 03 §4.10): de noche, con la pantalla atenuada, un arrastre desde el indicador es exigente. Arreglo (S, exige que el dueño revise 03 §4.10 y reabra D-29, `DECISIONES.md:72`, "Se queda" sin control de cierre): palabra "Cerrar" en tinta secundaria a la derecha de `SheetHeader`.

**A-62 · mayor · El toque en Noche pausa sin avisar** (`FullScreenControl.swift:157-159`): quien busca la salida toca y silencia la app. Arreglo (S): tercera frase de la intro y que el primer toque de la instalación solo encienda la intro.

**A-63 · mayor · Guardar la mezcla solo por pulsación larga** (`PageView.swift:448-453`, `MixesSheet.swift:275-287`); la única pista está en otra hoja (`mezclas.vacio`). Arreglo (S): "Guardar…" como valor visible de la fila "Esta noche" en Mezclas; en la página, "Guardar" bajo el nombre cuando la mezcla viva difiere de la cargada.

**A-64 · menor · Barra en dos de cinco hojas** (`PageBar.swift:14-15`; Temporizador, Marea y Ajustes sin barra): "nada bloquea el sonido" (03 §4.11) vale para dos de cinco. Con A-67 en su versión S (barras de hoja solo con palabras) la frase sigue valiendo para dos de cinco; la barra única es decisión del dueño.

**A-65 · menor · La palabra de la prueba en la cabecera no parece botón** (`PageView.swift:826-877`, versalita 18 pt). Arreglo (S): verbo y punto medio, o moverla a la segunda línea del estado como acción de texto.

**A-66 · menor · Documentación de navegación desfasada**: 03:300 (Capas sobre negro) frente a `SheetStyle.swift:9`; 07:145 (intro 10 s) frente a 4 s; 07:9 ("botón visible bajo Controles visibles de noche") frente a `ESTADO.md:257`. Arreglo (S): `docs/design/NAVEGACION.md` con el mapa y las decisiones sobre A-54 a A-63.

No verificado en dispositivo: tiempos reales de la pulsación larga con la pantalla atenuada; si el `DragGesture(minimumDistance: 0)` de `FullScreenControl` compite con el gesto del borde inferior; el recorrido de VoiceOver por la fila nueva de Noche.

## 8. Privacidad, seguridad y App Review

### 8.1 Lo que está bien y conviene no tocar

Sin red: `grep` de `URLSession|URLRequest|NWConnection|CFNetwork|http` solo da las dos URL que abre el sistema (`ProSheetLogic.swift:381, 390`), ocultas mientras `AppLinks` esté vacío; `SettingsTests.swift:597-623` falla con `URLSession`, `requestReview` o cualquier dirección de correo. Sin identificadores ni permisos: ningún `identifierForVendor`, `CoreLocation`, `HealthKit`, `UNUserNotificationCenter`, `WKWebView`, `CloudKit`; `Info.plist` sin claves `NS*UsageDescription`; entitlements vacío. Llavero `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly` sin sincronizar ni grupo (`KeychainTrialStorage.swift:30`). StoreKit 2 solo `.verified`, `finish()` tras la compra, `revocationDate == nil` (`AppStoreProStore.swift:33, 91-93`). `PrivacyInfo.xcprivacy` declara `UserDefaults` con `CA92.1`, lo único que hace falta (el monotónico es `DispatchTime`). Sin secretos versionados; `ExportOptions.plist` con marcador `TEAM_ID` validado por el script (`archive-testflight.sh:83-85`). CI con `permissions: contents: read`, acciones fijadas por SHA, disparador `pull_request`. D-11 aplicada: no queda "nunca se repite" en fichas, catálogo ni README; `ARCHITECTURE.md:75` explica el periodo con honestidad. El catálogo y las fichas pasan las dos listas negras (`CopyLintTests`).

### 8.2 Lo que falla

**A-74 · bloqueante · 5.1.1(i): la política no se puede leer dentro de la app.** `WhatIsNotHerePage` (`SettingsSheet.swift:356-395`) dibuja `lo_que_no_hay.lista` y `lo_que_no_hay.resena` y nada más; `grep privac` en `SleepNoise/` solo da un comentario. `docs/store/notas-revision.md:79, 105` ya retiraron la frase; D-06 y `ESTADO.md:613` lo tienen abierto desde el 17-11. Arreglo (S-M): bloque `lo_que_no_hay.politica.*` con el texto corto de `docs/privacy/index.md` en EN y ES bajo una versalita "datos" (sin "Privacidad" como título, guía §0.2); devolver la línea a las notas y recontar; test de que existe en los dos idiomas y pasa `CopyLintTests`.

**A-75 · bloqueante · La URL de privacidad no existe y Pages publicaría toda `docs/`.** `docs/privacy/index.md:17, 18, 22, 32, 33, 37` conservan los marcadores; no hay `docs/_config.yml`; `docs/store/README.md:25-49` y `GUIA.md:188` reconocen que ninguna forma de publicar solo `privacy/` está hecha ni probada. Arreglo (S + tres datos del dueño, D-05): `_config.yml` con `include: [privacy]` y la lista `exclude` de `docs/store/README.md:31-49` más `briefs` y `lanzamiento`; comprobar los 404 tras activar.

**A-76 · mayor · El calendario está vencido y ningún documento lo dice.** `CHECKLIST-ENVIO.md:11-24` reparte tareas del 01-12 al 11-12; las del 01 al 04 no constan como hechas (`AppLinks` vacío, política con marcadores, `README.md:57` "Not submitted", sin etiquetas, S-11 y S-12 pendientes). `PLAN-SIMPLE-1.0.md:126-128` y `README.md:76` siguen con el 11-12. Arreglo (S): re-fechar sobre D-03 (18-12) o la tercera fecha (04-01) y que los otros dos remitan.

**A-77 · mayor · MetricKit: cuatro documentos, cuatro versiones.** `PRIVACY.md:43` (ES) lo declara y dice que queda fuera de las copias de seguridad (solo cierto del fichero); `PRIVACY.md:19` (EN) no lo menciona; `privacy/index.md` tampoco; `docs/store/privacidad.md:20` lista los marcos sin `MetricKit`; `notas-revision.md:25` dice "no analytics". Arreglo (S, con A-02): si sale de Release, quitar el párrafo; si se queda, la misma frase en los cuatro, borrar la copia en `UserDefaults` y llamar a `clear()` al elegir "Pintura: Nunca".

**A-78 · mayor · 3.1.1: la nota de la prueba no nombra lo que deja de estar disponible.** `pro.prueba.empezar.nota` dice qué sigue gratis; `notas-revision.md:112-127` reconoce que la tercera condición "se deduce"; D-09 abierta desde el 17-11. Arreglo (S): una frase más en la misma cadena, en los dos idiomas, que nombre las texturas de Pro, la Marea y las mezclas sin límite; recontar la altura del pie (`ESTADO.md:435`).

**A-79 · mayor · La guía de copy sigue aprobando "nunca se repite".** `10-GUIA-DE-COPY.md:87, 110, 969` y `PLAN-MAESTRO-2026-11-16.md:9`; un agente que siga la guía reintroduce la afirmación que `ARCHITECTURE.md:75` reconoce falsa. Arreglo (S): "No hay archivo ni bucle" en las tres líneas con nota D-11; PLAN-MAESTRO marcado como histórico. Cuando llegue A-27, la afirmación se puede recuperar con su prueba.

**A-80 · mayor · Metadatos con riesgo 2.3.7 y 2.3.2.** Subtítulo inglés "Sleep sounds. Pay once." (`ficha-en.md:17`), captura 1 con condiciones de precio (`ficha-es.md:111-134`); capturas 3 y 4 enseñan seis capas y la Marea sin decir que son de Pro (`ficha-es.md:152, 168`); la enmienda del tercer párrafo está redactada (`:88`) y D-18 la deja fuera por defecto. Arreglo (S, sin código): usar las reservas desde el primer envío.

**A-81 · mayor · `docs/store/privacidad.md` describe la app del 17-11**: sin `MetricKit`; `:63` cree que `LSApplicationCategoryType` fija la categoría, cuando es una clave de macOS que iOS ignora (`Info.plist:34-35`). Arreglo (S): re-fechar, añadir el diagnóstico local, corregir §4 y valorar quitar la clave del plist.

**A-82 · menor · `archive-testflight.sh`**: seguro (`set -euo pipefail`, equipo validado, sin `altool`), pero `:17-19` dice que el equipo "se escribe solo en `.build/`" y `xcodebuild archive` (`:124-130`) no lleva `-derivedDataPath`; sin `-allowProvisioningUpdates` fallará en un Mac sin perfil de distribución y `TESTFLIGHT.md §1` no lo prevé. S.

**A-83 · menor · El test que vigila los fuentes no vigila los marcos** (`SettingsTests.swift:608`): nada impide `import Network`, `CloudKit`, `AdSupport`, `AppTrackingTransparency`, `CoreLocation`, `WebKit`, `HealthKit`, `UserNotifications`. Arreglo (S): lista blanca de `import`.

**A-84 · menor · README y CHANGELOG desactualizados**: `README.md:61` cita un commit del 17-11 y "700 tests" (el suelo es 754); `CHANGELOG.md:28` termina en el PR 18. S.

**A-85 · menor · Tres guías cuentan lo mismo de tres maneras**: `GUIA.md:70-79, 92, 102` habla de S-08 sin fusionar; `GUIA.md §11` describe el archivo a mano mientras `TESTFLIGHT.md §3` manda el script; `TESTFLIGHT.md §6-§7` duplica `BETA.md §3, §5`. S-M.

**A-86 · menor · La opción A de palabras clave sigue en las fichas** (`ficha-es.md:40`, `ficha-en.md:48`) con palabras que AGENTS §5.4 veta sin excepción. S.

**A-87 · menor · CI: `brew install xcodegen` sin versión fijada** (`ci.yml:75`). S.

**A-88 · menor · La prueba de 7 noches no es repetible en el aparato del revisor** (`notas-revision.md:107`). Arreglo (S): una línea en las notas; D-10 (producto de precio cero) preparada sobre el papel.

Directrices, una a una: 3.1.1 cumple salvo A-78; 2.5.4 cumple (`UIBackgroundModes` solo `audio`); 5.1.1 sostenible como "Data Not Collected" salvo A-74, A-75 y la coherencia de A-77; 4.0 sin nada que señalar; 1.4 sin afirmaciones de salud; 2.3.2 y 2.3.7 en A-80; 5.1.1(v) no aplica (sin cuenta).

## 9. Documentos

Bien: `AGENTS.md` corto y vigente; `PLAN-SIMPLE-1.0.md` manda; `ESTADO.md` al día hasta el PR 22; `lenguaje-pictorico.md` y `propiedad-intelectual.md` cumplen la disciplina de nombres; los seis documentos de `docs/store/` pasan el lint. Deriva detectada (cada tema, dónde está bien y dónde no): MetricKit (A-77); política en la app (A-74); fechas (A-76); "nunca se repite" (A-79); archivo de TestFlight y beta (A-85); suelo de tests e historial (A-84); categoría (A-81); palabras clave (A-86); navegación (A-66). Sobra o conviene marcar como histórico: `PLAN-MAESTRO-2026-11-16.md`, `PLAN-DESARROLLO-AGENTES-2026-11-16.md` (88 KB sustituidos por PLAN-SIMPLE), `REVIEW-2026-11-15.md:126, 137` ("Never loops" como propuesta). `docs/PRIVACY.md` y `docs/privacy/index.md` dicen lo mismo con dos redacciones: `index.md` debería ser la única política.

## 10. Tabla única de hallazgos

Área: cód (código), ren (rendimiento), aud (audio), ui (interfaz), mov (movimiento), nav (navegación), rev (privacidad y App Review), doc (documentos).

| Id | Sev. | Área | Dónde | Coste | Tanda |
|---|---|---|---|---|---|
| A-01 | mayor | cód | `SleepAudioEngine.swift:288-295`, `MixerModel.swift:1884` | M | T0 |
| A-02 | mayor | cód | `AppRoot.swift:12`, `PaintMetrics.swift:63-95` | S | T0 |
| A-03 | mayor | cód | `DSPGeneratorTests.swift:842-890` | S | T0 |
| A-04 | mayor | cód | `ProStoreTests.swift:39,270,289`, `DSPGeneratorTests.swift:883` | M | 1.0.1 |
| A-05 | menor | cód | `Filters.swift:40-43`, `FanTexture.swift:47` | S | T2 |
| A-06 | menor | cód | `RenderState.swift:21-35` | S | T2 |
| A-07 | menor | cód | `MixerModel.swift:1584-1585` | S | T1 |
| A-08 | menor | cód | `MixerModel.swift:79,81` | S | T1 |
| A-09 | menor | cód | `MixerModel.swift:908-917` y otros | S | 1.0.1 |
| A-10 | menor | cód | `MixStore.swift:15-16`, `SleepTimerController.swift:66` | M | 1.1 |
| A-11 | menor | cód | `MixerModel.swift` (2.109 líneas) | L | 1.1 |
| A-12 | menor | cód | `PageView.swift:35-52, 609-641` | M | T1 |
| A-13 | menor | cód | `AppRoot.swift:21-38` | S | 1.0.1 |
| A-14 | menor | cód | `PageView.swift:225, 265` | S | T1 |
| A-15 | menor | cód | `PurchaseManager.swift:545-546` | S | 1.0.1 |
| A-16 | mayor | ren | `AudioSessionConfigurator.swift:13` | S | T2, tras medir |
| A-17 | mayor | ren | `MixerModel.swift:2029-2042` | M | T0 |
| A-18 | menor | ren | `PaintRasterizer.swift:203-204`, `Pigment.swift:267` | S | T4 |
| A-19 | menor | ren | `PaintPulse.swift:43`, `SoundLine.swift:97` | S | T1 |
| A-20 | menor | ren | `PaintMetrics.swift:107` | S | T0 |
| A-21 | mayor | ren | `ESTADO.md:774` (condición de envío, D-58 y D-14) | M | T0 |
| A-22 | mayor | aud | siete texturas, senos de nivel | M | T2 |
| A-23 | mayor | aud | `RainTexture.swift:12,15,25,65,82` | M | T2 |
| A-24 | mayor | aud | `RenderState.swift:154-155, 225-226` | M | T2 |
| A-25 | mayor | aud | `ThunderTexture.swift:19,68,97,113-115` | L | T5 |
| A-26 | mayor | aud | trims y `DSPGeneratorTests.swift:79-82` | S | T1 |
| A-27 | mayor | aud | `XorShift32.swift`, `ficha-es.md:31` | S | T2 |
| A-28 | mayor | aud | `SampleRamp.swift:88-98`, `FadeCurve.swift:5-12` | S | T1 |
| A-29 | mayor | aud | `CampfireTexture.swift:41-42,52,61-70` | M | T5 |
| A-30 | mayor | aud | `OceanTexture.swift:40-41,61-68` | M | T2 |
| A-31 | mayor | aud | `RenderState.swift:170`, `EngineCommand.swift` | M | T2 |
| A-32 | menor | aud | `FanTexture.swift:33,51,53` | S | T2 |
| A-33 | menor | aud | `BrookTexture.swift:32-45`, `CabinTexture.swift:33-57` | M | T5 |
| A-34 | menor | aud | `MixerModel.swift:74, 832-844, 2047-2058` | S/M | T2 |
| A-35 | menor | aud | `WhiteNoise.swift:6,13`, `BrownNoise.swift:8-10` | S | T1 |
| A-36 | menor | aud | `RenderState.swift:98, 212-216`, `WindTexture.swift:44,48` | S | T2 |
| A-37 | menor | aud | Marea: `weight`, `dissolveSeconds` | S | T2 |
| A-38 | bloq. | ui | `PaintScene.swift:20-22, 45-51`, `PaintVeil.swift:61-66` | M | T1 |
| A-39 | mayor | ui | `PageView.swift:631-640`, `PaintStore.swift:83`, `PaintWindow.swift:85-91` | S | T1 |
| A-40 | mayor | ui | `Pigment.swift:177`, `PaintScene.swift:713-777` | S (constantes) / L | T1/T4 |
| A-41 | mayor | ui | `MixesSheet.swift:128-139,439`, `HousePaint.swift:24-34` | M | T1/T4 |
| A-42 | mayor | ui | `LevelRule.swift:164-174` | S, decisión | T1 |
| A-43 | mayor | ui | `PageView.swift:114-116`, `SoundLine.swift:5-7` | S/M | T1/T4 |
| A-44 | mayor | ui | `TimerSheet.swift:54,113,125,219` | S | T1 |
| A-45 | mayor | ui | `TideSheet.swift:118-135`, `TideLine.swift` | M | T3 |
| A-46 | mayor | ui | `PaintPulse.swift:40-60`, `PaintBreath.swift` | M | T3 |
| A-47 | menor | ui | `NightCover.swift:40-47`, `PageView.swift:198-206` | S-M | T3 |
| A-48 | menor | ui | `SheetStyle.swift:9-11`, D-31 | S, decisión | T1 |
| A-49 | menor | ui | `SettingsSheet.swift:69,117,356-385` | S | T0 |
| A-50 | menor | ui | `EditorialRow.swift:62-70`, `HairlineAction.swift` | S | 1.0.1 |
| A-51 | menor | ui | `PageView.swift:1003-1006` | S | T1 |
| A-52 | menor | ui | `NightScreen.swift:78` | S | T3 |
| A-53 | menor | ui | `PageStage` (DEBUG) | S | 1.0.1 |
| A-54 | bloq. | nav | `NightScreen.swift:160-231`, `BedtimeScreenPolicy.swift:54` | S | T1 |
| A-55 | mayor | nav | `PageView.swift:443-446` | S | T1 |
| A-56 | mayor | nav | `MixesSheet.swift:218-241`, `PageView.swift:722-724` | S | T1 |
| A-57 | mayor | nav | `EditorialRow.swift:3-9`, `TextAction.swift:32` | S-M | T1 |
| A-58 | mayor | nav | `LevelTouchSurface.swift:17-20` | M | T5 |
| A-59 | mayor | nav | `NightScreen.swift:191-193`, `PageView.swift:974-980` | M | T5 |
| A-60 | mayor | nav | `SheetStyle.swift:9-11`, `PageView.swift:697` | S | T1 |
| A-61 | mayor | nav | `SheetStyle.swift:3-7` | S | T3 |
| A-62 | mayor | nav | `FullScreenControl.swift:157-159` | S | T1 |
| A-63 | mayor | nav | `PageView.swift:448-453`, `MixesSheet.swift:275-287` | S | T3 |
| A-64 | menor | nav | `PageBar.swift:14-15` | S | T3 |
| A-65 | menor | nav | `PageView.swift:826-877` | S | T3 |
| A-66 | menor | nav | `docs/design/03:300`, `07:9,145` | S | T1 |
| A-67 | mayor | mov | `MixesSheet.swift:155`, `LayersSheet.swift:98`, `PageView.swift:166-172` | S (M-L con decisión) | T3 |
| A-68 | mayor | mov | `PageView.swift:281, 437-438, 536-547` | S/M | T1/T2 |
| A-69 | menor | mov | `FullScreenControl.swift:174-215` | S | T3 |
| A-70 | menor | mov | `PageView.swift:1244, 1273` | S-M | T3 |
| A-71 | menor | mov | `PaintBreath.swift:35`, `PaintPulse.swift:52-58` | S | T3 |
| A-72 | menor | mov | `PageView.swift` (primer `onAppear`) | S | T3 |
| A-73 | menor | mov | `PageView.swift:424-445` | S | T1 |
| A-74 | bloq. | rev | `SettingsSheet.swift:356-395` | S-M | T0 |
| A-75 | bloq. | rev | `docs/privacy/index.md:17-37`, `docs/_config.yml` (no existe) | S | T0 |
| A-76 | mayor | doc | `CHECKLIST-ENVIO.md:11-24`, `PLAN-SIMPLE-1.0.md:126-128` | S | T0 |
| A-77 | mayor | doc | `PRIVACY.md:19,43`, `privacy/index.md`, `privacidad.md:20` | S | T0 |
| A-78 | mayor | rev | `pro.prueba.empezar.nota`, `notas-revision.md:112-127` | S | T0 |
| A-79 | mayor | doc | `10-GUIA-DE-COPY.md:87,110,969` | S | T0 |
| A-80 | mayor | rev | `ficha-en.md:17`, `ficha-es.md:88,111-168` | S | T0 |
| A-81 | mayor | doc | `docs/store/privacidad.md:3,20,63` | S | T0 |
| A-82 | menor | doc | `scripts/archive-testflight.sh:17-19,124-130` | S | 1.0.1 |
| A-83 | menor | rev | `SettingsTests.swift:608` | S | T0 |
| A-84 | menor | doc | `README.md:61`, `CHANGELOG.md:28` | S | T0 |
| A-85 | menor | doc | `GUIA.md §2, §11`, `TESTFLIGHT.md §6-§7` | S-M | 1.0.1 |
| A-86 | menor | doc | `ficha-es.md:40`, `ficha-en.md:48` | S | T0 |
| A-87 | menor | doc | `.github/workflows/ci.yml:75` | S | 1.0.1 |
| A-88 | menor | rev | `notas-revision.md:107` | S | T0 |

Recuento (contado sobre la tabla): 4 bloqueantes (A-38, A-54, A-74, A-75), 42 mayores, 42 menores. Por tanda, contando los compartidos en las dos: T0 19, T1 26 (22 propios, más A-68 con T2 y A-40, A-41 y A-43 con T4), T2 14 (12 propios, A-68 y A-16 tras medir), T3 13, T4 4 (1 propio y las partes L de A-40, A-41 y A-43), T5 5, 1.0.1 9, 1.1 2.

## 11. Qué bloquea el envío y qué puede esperar

**Bloquea el envío de 1.0 (T0, de tres a cinco días de máquina más los datos del dueño):** A-74 política en la app; A-75 URL y `_config.yml` (depende de D-05); A-78 nota 3.1.1; A-01 y A-17 reintento del motor (criterio de este informe: una beta de sueño no puede perder la noche en silencio); A-77 los cuatro documentos de privacidad iguales sobre MetricKit (A-02 es la misma coherencia; quitarlo de Release es decisión del dueño, D-58); A-80 metadatos de reserva; A-76 fechas.

**Condiciones de envío que no son código** (ya cerradas como tales en `DECISIONES.md` y `CHECKLIST-ENVIO.md`; ninguna hecha): medida de batería de 20:00 a 21:00 (D-58, `PRUEBAS-EN-DISPOSITIVO.md` §11.1, A-21); prueba de cinco segundos (D-58, §11.2); escucha de las once texturas (D-04, `ESCUCHA.md`); compra en sandbox (D-13, §8); una noche entera con medida de energía (D-14, §1); VoiceOver, media hora (D-15). Con T0 cerrada y estas seis hechas, la app es enviable con la pintura y el sonido de hoy; con T0 sola, no.

**Conviene antes de enviar, no bloquea (T1, de seis a diez días de máquina en la escala de este informe):** lo que más cambia la percepción con menos riesgo: la ventana sin cortes y el nacimiento de 2 s, una pasada de desfiguración de los motivos solo con constantes (A-40, parte S), la navegación de radio uno, la sonoridad igualada y el fundido en decibelios, Capas con cuenta y sin "Mezclas", la hoja de Mezclas que baja sola. Si el calendario de D-03 (18-12) no da para T1 entera, el mínimo es A-54, A-56, A-39 y A-38.

**1.0.1:** A-04, A-09, A-13, A-15, A-50, A-53, A-82, A-85, A-87, y lo que T2 y T3 no lleguen a tiempo. A-16 y A-34 van en T2: el primero solo si la lectura de `ioBufferDuration` en el iPhone lo justifica, el segundo por el remapeo de las mezclas guardadas.

**1.1:** A-10, A-11, T4 (Pigmento 2 entero), T5 (trueno, hoguera, arroyo, cabina, viento, bus de timbre, arco de la noche, Madrugada desde la página, enseñar el arrastre).

## 12. Materiales

- Este informe: `docs/auditoria/AUDITORIA-2026-12-06.md`.
- Dirección y plan por tandas: `docs/design/13-DIRECCION-2-IMAGEN-SONIDO-MOVIMIENTO.md`.
- Maquetas, láminas, medidas y audios antes y después: `docs/design/direccion-2/` (índice en su `README.md`).
- Capturas completas, renders WAV largos, espectrogramas y bancos quedaron fuera del repo por tamaño (1,2 GB); se regeneran con `scripts/screenshots.sh`, los estados `-pageState` y los renders offline de §2.

## 13. Registro de revisión

Corrección del 06-12-2026 sobre la primera versión de este informe, hallazgo a hallazgo comprobado contra la repo (`main e9ae182`) y los materiales de `direccion-2/`.

Aplicado: A-38 tenía tres cortes y son dos (el salto en y = 152 era la línea de estado; la ventana del código va de 172 a 412 pt, `PaintScene.swift:12, 46-49`); A-28 con las cifras de la curva real `t·t·(3 − 2t)` y la cita `FadeCurve.swift:5-12` (`FadeShape.swift` no existe); A-16 marcado como estimación sin medida en dispositivo y fuera de T1; A-22 con la decorrelación por textura; A-25 y §5.1 con lo que empeora en el trueno del prototipo y la definición de "clics/s"; A-37 y §5.1 con una sola métrica de la Marea; A-42 sin la línea de nivel teñida (AGENTS §5.9, `lenguaje-pictorico.md` §1); A-46 con un solo parámetro que respira; A-01 sin temporizador periódico (§4.1, 03 §3.7); A-02 reescrito sobre D-58 y fuera de "qué bloquea"; A-21 pasa a condición de envío; A-44, A-56 (872 de 874 pt), A-58 (`NightWindow`), A-59 (D-33, C27), A-67 y A-64 (las hojas nacen del borde inferior), A-69, A-54 (C47, `longestPress`), A-48, A-60, A-61, A-49 con las decisiones D-31, C-30, D-29, D-30 citadas; citas de `PaintVeil.swift:61-66`, `EngineCommand.swift` (33 líneas), `MixerModel.minimumSessionLevel` (`:74`), AGENTS §4.9 en A-03; §1 y §11 con las seis condiciones de envío que no son código y las escalas de T0 y T1 recostadas; §10 recontado (42 y 42; tandas con compartidos).

Rechazado: la cita de `notas-revision.md` en `docs/lanzamiento/` no existe en este informe ni en el documento 13 (ambos la citan sin carpeta o en `docs/store/`); se añadió la carpeta en A-74 por claridad.

No hecho: la lámina `ui-ventana-tres-cortes.png` conserva nombre e imagen; el texto explica que la línea de estado está arriba y los dos cortes debajo.
