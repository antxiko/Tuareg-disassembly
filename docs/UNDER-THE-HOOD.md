# Under the hood

## The numbers

| | |
|---|---|
| Dump | sha1 `95d8e8087182704701bf7512356db0544fabe4a3` |
| Bytes in the listings | 55,317 |
| Code | 12,504 bytes |
| Data, all of it named | 42,813 bytes |
| Instructions | 5,669, 4,701 of them commented: 82.9% |

Reassembled, the listings give back **the whole tape, byte for byte**.

The names of the routines, variables and data were written by hand, and so were some fifty comments. The rest of the comments are written by a program of ours from those names. The listings are in Spanish. Some routines come from *Black Beard*, by the same programmer, and we kept their names.

## The pieces

| | |
|---|---|
| `topo.asm` | the Topo Soft intro |
| `cargador.asm`, `lector.asm`, `paginas.asm`, `ranuras.asm` | they read the tape and find the RAM |
| `pantalla.asm` | the loading screen |
| `base.asm` | the houses, the people, the music and part of the drawings |
| `juego.asm` | the program and the city |

![the intro](imagenes/presentacion.gif)

## A city in 1,296 bytes

Each view takes **six bytes**: four house fronts, the ground and the ways out. A front is six blocks, chosen from 54. With 100 fronts they made 216 views, and every one of them lines up with the next.

The streets are put together in memory, and only the pieces somebody has walked over are repainted. It makes about **six turns a second**.

The figures are only drawn facing right: the ones facing left are turned round on the fly with a table of 256 bytes.

| In `juego.asm` | |
|---|---|
| `cambia_el_escondite` (0x85E2) | drawing the hiding place |
| `monta_la_calle` (0x8A8C) | putting a street together |
| `pinta_una_figura` (0x8B84) | painting a figure |
| `mira_la_puerta_del_hotel` (0x8E5B) | the inn |
| `mira_la_casa_de_comidas` (0x8ED2) | the eating house |
| `mira_la_armeria` (0x8F43) | the gunsmith |
| `empieza_la_partida` (0x9256) | starting far from Zoraida |
| `pasa_un_minuto` (0x9311) | the clock |
| `mueve_a_la_gente` (0x9802) | moving all 182 people |
| `rutina_segun_donde_este` (0x9C68) | which way people go |
| `da_un_consejo` (0x9E24) | the informer's advice, or his lie |
| `enfada_a_su_barrio` (0xA56F) | angering a district |
| `mueve_a_los_de_dentro` (0xA593) | the four inside |
| `toca_la_musica` (0xA9D9) | the music |

| In `base.asm` | |
|---|---|
| `donde_esta_todo` (0x7D04) | the test routine |


## The other copies

- **Disks:** the same game.
- **Cartridges:** two, made later from the tape. One of them is a copy of the memory of a game already running.
- **Ghibli**, in the Italian magazine *New Games MSX*, issue 19: the same game with its texts in Italian and its authors' names removed.

## Checked

- All 216 views, dot by dot against what the game draws.
- That every street leads both ways, and that all 108 crossings can be reached.
- The prices and times of the shops, the informers inside and outside the district, the thief, the neighbours, the four men in the house, the third midnight and the test routine.

**Not checked:** we have not tried it on a real MSX, or with a joystick. We have not played one whole game through: the scenes are reached by changing the memory. We have compared the other copies, not played them. And nobody has listened to these sounds next to the originals.

## Rebuilding it

Put your tape in the root as `tuareg.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
