"""El juego en el emulador: el menu, una partida y cualquier cruce de la ciudad."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from maquina import INICIO, VUELTA, Maquina  # noqa: E402

MINUTO, HORA, DIA, ENERGIA, CANSANCIO, CASA, DINERO, CRUCE = 0x88AB, 0x88AC, 0x88AD, 0x88B0, 0x88AF, 0x88C7, 0x88CA, 0x88D0
X, Y, MIRA, ARMA, DISPAROS, MODO, FICHA, FIN, ESPERA_FIN, EFECTO = 0x88D7, 0x88D8, 0x88DE, 0x88E0, 0x88E1, 0x88BD, 0x88E9, 0x88D6, 0xA870, 0x8822
GENTE, N_GENTE, DENTRO, BOCADILLO, FINAL, OCULTA, DISPARAN = 0x5303, 182, 0xDE5A, 0x88C1, 0xA7E9, 0x7D03, 0x5B33
BASE = {}


def cuadros(g, n, *pcs):
    for _ in range(n):
        p = g.un_cuadro(*pcs)
        if p is not None and p in pcs:
            return p
    return None


def toca(g, *t, n=12, luego=10):
    g.pulsa(*t)
    cuadros(g, n)
    g.pulsa()
    cuadros(g, luego)


def pon(k):
    g = BASE["g"].vuelve(BASE[k])
    g.pulsa()
    return g


def menu():
    if "menu" not in BASE:
        g = BASE["g"] = Maquina().carga(INICIO)
        cuadros(g, 80)
        BASE["menu"] = g.guarda()
    return pon("menu")


def partida(casa=None):
    """El 0. Con casa, de 0 a 46, Zoraida se esconde en ella"""
    if casa not in BASE:
        g = menu()
        g.pulsa("0")
        if casa is not None:                                  # justo antes de preparar a la gente
            cuadros(g, 200, 0xA554)
            a = F.CASAS + 9 * casa
            g.pon(CASA, [a & 255, a >> 8])
        cuadros(g, 12)
        g.pulsa()
        cuadros(g, 2000, VUELTA)
        BASE[casa] = g.guarda()
    return pon(casa)


def cruce(g, col, fila, norte=True, x=0x50, y=0x50):
    """Pone al tuareg en ese cruce y repite lo que hace el juego al llegar (0x8A18)"""
    a = F.ficha(col, fila, 0 if norte else 1)[0]
    g.pon(CRUCE, [col, fila])
    g.pon(FICHA, [a & 255, a >> 8])
    g.mem[MIRA] = 0x80 if norte else 0
    g.mem[X], g.mem[Y] = x, y
    g.z.sp, g.z.pc = 0x6BCB, 0x8A18
    cuadros(g, 200, VUELTA)
    return g


def sin_gente(g):
    """Todos lejos, para que nadie moleste"""
    for k in range(N_GENTE):
        g.mem[GENTE + 10 * k] |= 0x80
        g.mem[GENTE + 10 * k + 2] = g.mem[GENTE + 10 * k + 4] = 99


def hasta(g, pc, tope=5000):
    p = cuadros(g, tope, pc)
    assert p == pc, "no llega a %04X" % pc


def dinero(g):
    return int("%x%02x" % (g.mem[DINERO + 1], g.mem[DINERO]))


def hora(g):
    return "%02x:%02x" % (g.mem[HORA], g.mem[MINUTO])
