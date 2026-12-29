#!/usr/bin/env python3
"""La musica y los sonidos: se ejecuta el motor de sonido del juego (0xA9D9), se apunta lo que escribe en el PSG y se sintetiza a su ritmo: una vez por
interrupcion, 50 por segundo.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

HZ = 50
MUSICA = [(0, 0x706C), (1, 0x7089), (2, 0x70CC)]
EFECTOS = {"sin_usar_0": 0, "sin_usar_1": 1, "cae_alguien": 2, "un_punto_menos": 3, "en_la_tienda": 4, "disparo": 5, "se_acaba": 6, "sin_usar_7": 7}
INI, FICHAS, CUENTAS, FIN, PON, TOCA, VUELTAS, TABLA = 0x6CAB, 0x6CB8, 0x6D42, 0x6D59, 0xA9BA, 0xA9D9, 0x6D50, 0x8827


def musica(voces, tope=50 * 900, una_vez=False, corta=None):
    """([escrituras de cada paso], por cual vuelve a empezar)"""
    g = P.menu()
    g.z.iff, g.z.sp = 0, 0x3000
    for v in range(3):
        g.llama(PON, a=v, de=0)
    for v, a in voces:
        g.llama(PON, a=v, de=a)
    g.z.iff = 0                                             # prepara_la_voz acaba con EI: sin esto se cuela algun paso de mas
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        # por donde va cada voz y lo que le queda de nota; las envolventes van a la deriva y no cuentan para saber si se repite
        e = b"".join(bytes(g.mem[FICHAS + 46 * v + 2:FICHAS + 46 * v + 6]) for v in range(3)) + bytes(g.mem[VUELTAS:FIN])
        if e in vistos:
            return out, vistos[e]
        vistos[e] = k
        if k == corta:
            return out, None
        if una_vez and k and not any(g.w(FICHAS + 46 * v + 2) or g.w(FICHAS + 46 * v + 4) for v in range(3)):
            return out, None
        g.llama(TOCA)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
    raise RuntimeError("no se repite")


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)

    def pon(n, cu, v, fin=None):
        todo, fundido = desarrolla(cu, v, hz=HZ, fundido=4.0)
        w = sintetiza(todo, hz=HZ, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fin or fundido, hz=HZ)
        print("%-18s %6.2f s, vuelve a %s, maximo %d" % (n, len(cu) / HZ, v, abs(w).max()))
    import formatos as F
    for n, k in EFECTOS.items():                              # cada uno escribe de golpe unos registros y deja que la envolvente del chip lo apague
        a = F.w(TABLA + 2 * k)
        pon(n, [[(F.M[a + 1 + 2 * q], F.M[a + 2 + 2 * q]) for q in range(F.M[a])]] + [[]] * 74, None)
    try:
        m = musica(MUSICA)
    except RuntimeError:
        m = musica(MUSICA, corta=90 * HZ)
    pon("musica", *m, fin=4.0)


if __name__ == "__main__":
    main(sys.argv[1])
