#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402

TOCADO = {}


class Camara:
    def __init__(self, g, caja=(0, 0, 256, 192), cada=1):
        self.g, self.im, self.t, self.k, self.caja, self.cada = g, [], [], 0, caja, cada

    def cuadros(self, n, *pcs):
        for _ in range(n):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            if self.k % self.cada == 0:
                x, y, z, w = self.caja
                i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)[y:w, x:z]
                if not self.im or (i != self.im[-1]).any():
                    self.im.append(i.copy())
                    self.t.append(self.k)
            self.k += 1
        return None

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def graba(nombre, tocado=None):
    def d(f):
        ESCENAS[nombre] = f
        if tocado:
            TOCADO[nombre] = tocado
        return f
    return d


ESCENAS = {}


import formatos as F  # noqa: E402


def pasos(c, *p):
    """[(teclas, cuadros)]"""
    for t, n in p:
        c.g.pulsa(*t)
        c.cuadros(n)
    c.g.pulsa()


def persona(g, k, tipo, col, fila, norte, x, y, arma=0xF0, dinero=0x50, enfadado=False, derecha=True):
    """Pone la ficha k de la gente en ese cruce"""
    g.pon(P.GENTE + 10 * k, [tipo, x if norte else 0x80, col - 1, 0x80 if norte else x, 9 - fila, y, arma, dinero,
                             (col - 1) // 3 | (9 - fila) // 3 << 2 | (0x10 if enfadado else 0) | (0x20 if derecha else 0) | (0 if norte else 0x40), 0])


def delante(lista, k, n, hora=0x12, casa=20):
    """Delante de una puerta, sin gente por la calle"""
    col, fila, lado, x = F.M[lista + n * k:lista + n * k + 4]
    g = P.partida(casa)
    P.sin_gente(g)
    g.mem[P.HORA] = hora
    g.mem[P.MINUTO] = 0
    P.cruce(g, col, fila, lado == 0x80, x + 4, 0x60)
    P.sin_gente(g)
    P.cuadros(g, 12)
    return g


@graba("presentacion")
def presentacion(r):
    P.BASE.clear()
    g = P.Maquina().carga(0x9470)
    c = Camara(g, cada=2)
    c.cuadros(3000, 0xDAC0, 0xE1)
    c.guarda(r)
    P.BASE.clear()


@graba("menu")
def menu(r):
    c = Camara(P.menu(), cada=2)
    c.cuadros(25)
    pasos(c, (("2",), 12), ((), 60), (("1",), 12), ((), 900))
    c.guarda(r)


@graba("empieza")
def empieza(r):
    g = P.partida()
    c = Camara(g)
    pasos(c, ((), 20), (("P",), 260), ((), 20), (("O",), 60), ((), 20))
    c.guarda(r)


@graba("tuerce", "se pone al tuareg en un cruce sin nadie")
def tuerce(r):
    g = P.partida(20)
    P.cruce(g, 2, 1, True, 0x6C, 0x5A)
    P.sin_gente(g)
    P.cuadros(g, 12)
    c = Camara(g)
    pasos(c, ((), 20), (("P",), 28), (("Q",), 130), ((), 30), (("O",), 80), ((), 20))
    c.guarda(r)


@graba("posada", "se pone al tuareg delante, a las dos de la madrugada y casi sin energia")
def posada(r):
    g = delante(F.HOTELES, 1, 5, 0x02)
    g.mem[P.ENERGIA] = 5
    c = Camara(g, cada=2)
    pasos(c, ((), 30), (("Q",), 130), ((), 420))
    c.guarda(r)


@graba("meson", "se pone al tuareg delante, a las dos de la tarde")
def meson(r):
    c = Camara(delante(F.COMIDAS, 2, 5, 0x14))
    pasos(c, ((), 30), (("Q",), 130), ((), 260))
    c.guarda(r)


@graba("armeria_compra", "se pone al tuareg delante, a mediodia")
def armeria_compra(r):
    c = Camara(delante(F.ARMERIAS, 4, 7, 0x12))
    pasos(c, ((), 30), (("Q",), 130), ((), 60), (("E",), 10), ((), 60), (("E",), 10), ((), 60), (("C",), 12), ((), 80))
    c.guarda(r)


@graba("confidente_habla", "se pone un confidente que viene andando")
def confidente_habla(r):
    g = P.partida(20)
    P.sin_gente(g)
    P.cruce(g, 2, 1, True, 0x90, 0x50)
    P.sin_gente(g)
    persona(g, 0, 5, 2, 1, True, 0x40, 0x50, arma=0xF5)            # con esa cuenta no se da la vuelta
    P.cuadros(g, 12)
    c = Camara(g)
    for _ in range(400):                                      # se espera a que llegue
        c.cuadros(1)
        if g.mem[0x88C4]:
            break
    c.cuadros(14)
    pasos(c, (("P",), 90), ((), 40))
    c.guarda(r)


@graba("ladron_roba", "se pone un ladron cerca")
def ladron_roba(r):
    g = P.partida(20)
    P.sin_gente(g)
    P.cruce(g, 2, 1, True, 0x40, 0x50)
    P.sin_gente(g)
    persona(g, 0, 3, 2, 1, True, 0xD0, 0x50, derecha=False)
    P.cuadros(g, 12)
    c = Camara(g)
    c.cuadros(220)
    c.guarda(r)


@graba("tiesto_cae", "se pone al tuareg cerca de una ventana con vecino")
def tiesto_cae(r):
    g = P.partida(20)
    P.cruce(g, 9, 9, True, 0x40, 0x50)
    P.sin_gente(g)
    a = next(q for q in range(153, 182) if F.M[P.GENTE + 10 * q + 2] == 7 and F.M[P.GENTE + 10 * q + 4] == 0)
    g.pon(P.GENTE + 10 * a, F.M[P.GENTE + 10 * a:P.GENTE + 10 * a + 10])
    P.cruce(g, 8, 9, True, 0x40, 0x50)
    for q in range(P.N_GENTE):
        if q != a:
            g.mem[P.GENTE + 10 * q] |= 0x80
    P.cuadros(g, 12)
    c = Camara(g)
    pasos(c, ((), 20), (("P",), 200), ((), 60))
    c.guarda(r)


@graba("en_la_casa", "se pone al tuareg delante de la casa de Zoraida; dentro, nadie le hace danio")
def en_la_casa(r):
    g = delante(F.CASAS, 20, 9, 0x12)
    c = Camara(g)
    pasos(c, ((), 20), (("Q",), 130), ((), 10))
    for k in range(3000):
        g.mem[P.ENERGIA], g.mem[P.DISPAROS] = 24, 0x40
        vivos = [q for q in range(4) if g.mem[P.DENTRO + 10 * q] & 15]
        if vivos:
            a = P.DENTRO + 10 * vivos[0]
            dx, dy = g.mem[a + 1] - g.mem[P.X], g.mem[a + 5] - g.mem[P.Y]
            t = (["Q"] if dy < -1 else ["A"] if dy > 1 else []) + (["P"] if dx > 40 else ["O"] if dx < -40 else ["P"] if dx > 0 and g.mem[0x88D9] else ["O"] if dx < 0 and not g.mem[0x88D9] else [])
            g.pulsa(*t + (["espacio"] if k % 14 < 7 else []))
        if c.cuadros(1, P.FINAL) == P.FINAL:
            break
    g.pulsa()
    c.cuadros(250)
    c.guarda(r, 2, 3.0)


@graba("donde_esta_todo", "se quita el RET de 0x7D03")
def donde_esta_todo(r):
    g = P.partida(20)
    P.sin_gente(g)
    g.mem[P.OCULTA] = 0
    c = Camara(g)
    pasos(c, ((), 60), (("P",), 260), ((), 20))
    c.guarda(r)


@graba("se_acaba", "se deja un punto de energia")
def se_acaba(r):
    g = P.partida(20)
    P.sin_gente(g)
    g.mem[P.ENERGIA], g.mem[P.CANSANCIO] = 1, 0xF0
    c = Camara(g)
    c.cuadros(330)
    c.guarda(r)


if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    for e in sys.argv[2:] or ESCENAS:
        ESCENAS[e](os.path.join(sys.argv[1], e + ".gif"))
