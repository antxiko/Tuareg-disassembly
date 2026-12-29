#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Tuareg'
EDITOR = 'Topo Soft'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/Tuareg-disassembly'
SHA1 = '95d8e8087182704701bf7512356db0544fabe4a3'
TAM = 55317
CODIGO = 12504
DATOS = 42813
RUTINAS = 777
INSTRUCCIONES = 5669
COMENTARIOS = 4701


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Tuareg</em> es un juego de Topo Soft de 1988 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Tuareg</em> is a 1988 Topo Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Tuareg - desensamblado comentado',
        'claim': 'Tres d&iacute;as para encontrar a Zoraida en una ciudad llena de gente. Con <b>el plano entero y las 47 '
                 'casas</b> donde puede estar, y <b>c&oacute;mo saber cu&aacute;ndo te mienten</b>.',
        'ficha': ['Topo Soft - <b>1988</b>',
                  '<b>un</b> jugador',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>95d8e808...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Tuareg - commented disassembly',
        'claim': 'Three days to find Zoraida in a city full of people. With <b>the whole plan and the 47 houses</b> where she '
                 'may be, and <b>how to tell when they are lying to you</b>.',
        'ficha': ['Topo Soft - <b>1988</b>', '<b>one</b> player', '<b>tape</b>', '<b>MSX</b>, 64 KB', 'Dump <b>95d8e808...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'keys, money, energy and time',
   'teclas, dinero, energ&iacute;a y tiempo'),
  ('THE-CITY.html', 'LA-CIUDAD.html', 'The city', 'La ciudad', 'the plan, street by street', 'el plano, calle a calle'),
  ('THE-PEOPLE.html',
   'LA-GENTE.html',
   'The people',
   'La gente',
   'who helps you and who does not',
   'qui&eacute;n ayuda y qui&eacute;n no'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'a tune and eight effects', 'una m&uacute;sica y ocho efectos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says, translated', 'todo lo que dice')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'how to find Zoraida, and what was left inside',
   'c&oacute;mo encontrar a Zoraida, y lo que se dejaron dentro')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
