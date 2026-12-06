# Audios antes y después

Cada fichero une dos partes con 1,5 s de fundido: primero el motor de `main e9ae182`, después el prototipo de la dirección de sonido. Las dos partes están igualadas por separado a −18 LUFS integrados, medidos sobre el fichero AAC ya codificado (ventanas interiores que dejan fuera 2 s en los extremos y 3 s a cada lado del fundido), con tolerancia ±0,3 LU, para comparar carácter y no volumen. AAC a 160 kbps; a 80 kbps el codificador añadía hasta 1,3 dB de energía de cuantización a los siseos y desigualaba las mitades después de igualarlas (la primera versión de estos montajes tenía el "después" de 1 a 2 LU más alto en cuatro de nueve). Para juzgar aspereza fina conviene regenerar los WAV.

Medida final (`ebur128`, integrado por mitad y pico verdadero):

| fichero | antes LUFS / dBTP | después LUFS / dBTP | duración |
|---|---|---|---|
| casa-rosa-y-lluvia | −17,9 / −6,4 | −18,2 / −8,0 | 58,5 s |
| casa-marron-y-hoguera | −18,0 / −3,8 | −18,1 / −5,0 | 58,5 s |
| textura-rain | −18,0 / −9,5 | −18,2 / −9,6 | 37 s |
| textura-ocean | −17,9 / −3,5 | −18,0 / −5,3 | 37 s |
| textura-thunder | −18,0 / −7,9 | −18,0 / −2,3 | 37 s |
| textura-campfire | −18,0 / −4,0 | −18,0 / −6,9 | 37 s |
| textura-brook | −18,1 / −6,5 | −18,0 / −8,3 | 37 s |
| textura-wind | −17,9 / −5,7 | −18,2 / −7,3 | 37 s |

El pico del trueno "después" (−2,3 dBTP frente a −7,9) es el mismo dato que la cresta de `medidas-sonido.md`: el prototipo del trueno queda abierto (documento 13 §3.5.8).

- `casa-rosa-y-lluvia-antes-despues-60s.m4a`: unos 29 s y 29 s de "Rosa y lluvia" (58,5 s con el fundido; el nombre conserva el 60 de la primera versión).
- `casa-marron-y-hoguera-antes-despues-60s.m4a`: unos 29 s y 29 s de "Marrón y hoguera".
- `textura-rain-antes-despues.m4a`, `textura-ocean-…`, `textura-thunder-…`, `textura-campfire-…`, `textura-brook-…`, `textura-wind-…`: unos 18 s y 18 s de cada textura al 100 % (37 s con el fundido). En el trueno "después" los huecos están comprimidos ×0,25 para que quepan dos retumbos en 20 s; en la app serían de 20 a 75 s.
- `cambio-de-mezcla-20ms-luego-1500ms.m4a`: el relevo de "Rosa y lluvia" a "Marrón y hoguera" en el segundo 4, primero con el suavizado de hoy (20 ms) y después con el fundido cruzado de 1,5 s propuesto.

Qué escuchar: en la lluvia, que el siseo deja de picar y aparece un cuerpo; en el mar, olas que llegan cuando llegan y se retiran oscuras; en la hoguera, que la sartén se vuelve brasa; en el trueno, que está lejos; en el viento, una ráfaga que sube deprisa y cae despacio; en el arroyo, burbujas que suben de tono. Y en todos, que nada se repite a compás.
