# Secretos y fallos

## Cómo encontrar a Zoraida

1. **Pregunta a un confidente.** Te dice la dirección que te queda más lejos: si ella está seis calles al oeste y dos al norte, dice oeste.
2. Síguela hasta que **se contradigan**. Los confidentes del barrio de Zoraida están enfadados desde el principio, y **mienten**: dicen cualquier dirección, o nada. Si nadie se aclara, estás en el barrio bueno.
3. Cuando uno **cobra y se calla** siempre, estás en el cruce exacto. Busca la puerta.

*Comprobado con ella en la casa 21: preguntamos en los 99 cruces de fuera de su barrio y todas las respuestas eran buenas. Dentro, 60 intentos dieron las cuatro direcciones, y 13 silencios.*

Los confidentes no saben que la ciudad da la vuelta, así que a veces te mandan por el camino largo.

## El escondite lo decide el chip de vídeo

En cada partida está en una de las 47 casas, pero el programa no la elige con números al azar. Mientras sale el menú, 50 veces por segundo, le pregunta al chip de vídeo si acaba de terminar una imagen, y mira **toda la respuesta** en vez de solo eso. Si alguien ya había preguntado durante esa imagen, la respuesta es otra, y entonces **el escondite pasa a la casa siguiente**.

Eso ocurre cuando se está escribiendo el menú o los créditos. **Así que cuanto más esperas en el menú, más abajo de la lista está ella.** Si empiezas pronto, estará en una de las primeras casas, arriba a la izquierda del plano.

Y tú siempre empiezas en la otra punta de la ciudad.

*Las respuestas del chip las medimos en otro emulador, openMSX: casi siempre 196, y 159 cuando se estaba escribiendo el menú.*

## La rutina de pruebas

El juego lleva una rutina que escribe **dónde estás y dónde está Zoraida**. Se la llama en cada vuelta, pero le cambiaron el primer byte por un «vuelve», y no hace nada.

![la rutina de pruebas](../imagenes/donde_esta_todo.gif)

*Le devolvimos ese byte (0x7D03). XPANT y YPANT son tu columna y tu fila, y a la derecha están las de Zoraida: 05 05.*

## Otros restos

- **Una salida.** En cada vuelta todavía mira la tecla **Y**, pero ya no hace caso de la respuesta. Detrás queda un trozo que volvía al BASIC.
- **Dos puertas falsas.** En la columna 4, fila 9, mirando al oeste, hay dos puertas que no llevan a ninguna parte.
- **Si la cinta falla**, el cargador se para para siempre y no dice nada.
