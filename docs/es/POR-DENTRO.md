# Por dentro

## Los números

| | |
|---|---|
| Volcado | sha1 `95d8e8087182704701bf7512356db0544fabe4a3` |
| Bytes en los listados | 55.317 |
| Código | 12.504 bytes |
| Datos, todos con nombre | 42.813 bytes |
| Instrucciones | 5.669, comentadas 4.701: el 82,9 % |

Al reensamblar los listados sale **la cinta entera, byte a byte**.

Los nombres de las rutinas, las variables y los datos están escritos a mano, y también medio centenar de comentarios. Los demás los escribe un programa nuestro a partir de esos nombres. Algunas rutinas vienen de *Black Beard*, del mismo programador, y conservan el nombre que les pusimos allí.

## Las piezas

| | |
|---|---|
| `topo.asm` | la presentación de Topo Soft |
| `cargador.asm`, `lector.asm`, `paginas.asm`, `ranuras.asm` | leen la cinta y buscan la RAM |
| `pantalla.asm` | la pantalla de carga |
| `base.asm` | las casas, la gente, la música y parte de los dibujos |
| `juego.asm` | el programa y la ciudad |

![la presentación](../imagenes/presentacion.gif)

## Una ciudad en 1.296 bytes

Cada vista ocupa **seis bytes**: cuatro fachadas, el suelo y las salidas. Una fachada son seis bloques, elegidos entre 54. Con 100 fachadas hicieron 216 vistas, y todas encajan con la de al lado.

Las calles se montan en la memoria, y solo se repintan los trozos por donde ha pasado alguien. Da unas **seis vueltas por segundo**.

Las figuras solo están dibujadas mirando a la derecha: las que miran a la izquierda se giran sobre la marcha con una tabla de 256 bytes.

| En `juego.asm` | |
|---|---|
| `cambia_el_escondite` (0x85E2) | sortear el escondite |
| `monta_la_calle` (0x8A8C) | montar una calle |
| `pinta_una_figura` (0x8B84) | pintar una figura |
| `mira_la_puerta_del_hotel` (0x8E5B) | la posada |
| `mira_la_casa_de_comidas` (0x8ED2) | el mesón |
| `mira_la_armeria` (0x8F43) | la armería |
| `empieza_la_partida` (0x9256) | empezar lejos de Zoraida |
| `pasa_un_minuto` (0x9311) | el reloj |
| `mueve_a_la_gente` (0x9802) | mover a los 182 |
| `rutina_segun_donde_este` (0x9C68) | hacia dónde tira la gente |
| `da_un_consejo` (0x9E24) | el consejo del confidente, o su mentira |
| `enfada_a_su_barrio` (0xA56F) | enfadar a un barrio |
| `mueve_a_los_de_dentro` (0xA593) | los cuatro de dentro |
| `toca_la_musica` (0xA9D9) | la música |

| En `base.asm` | |
|---|---|
| `donde_esta_todo` (0x7D04) | la rutina de pruebas |


## Las otras copias

- **Disquetes:** el mismo juego.
- **Cartuchos:** dos, hechos después a partir de la cinta. Uno es una copia de la memoria con el juego ya en marcha.
- **Ghibli**, en la revista italiana *New Games MSX*, número 19: el mismo juego con los textos en italiano y sin los nombres de sus autores.

## Comprobado

- Las 216 vistas, punto a punto contra lo que pinta el juego.
- Que todas las calles van y vuelven, y que se llega a los 108 cruces.
- Los precios y las horas de las tiendas, los confidentes dentro y fuera del barrio, el ladrón, los vecinos, los cuatro de la casa, la tercera medianoche y la rutina de pruebas.

**Sin comprobar:** no lo hemos probado en un MSX de verdad, ni con joystick. No hemos jugado una partida entera seguida: a las escenas se llega cambiando la memoria. Las otras copias están comparadas, no jugadas. Y nadie ha escuchado estos sonidos al lado de los originales.

## Rehacerlo

Pon tu cinta en la raíz como `tuareg.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
