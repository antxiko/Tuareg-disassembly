#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py).

Uso: imagenes.py carpeta
"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla  # noqa: E402

AZUL = 5
COLOR = {"posada": (64, 200, 255), "meson": (80, 220, 90), "armeria": (255, 200, 40), "casa": (255, 70, 70)}
LETRA = {"posada": "P", "meson": "M", "armeria": "A"}


def dibuja(i, s=1):
    return pantalla.a_imagen(np.asarray(i, np.uint8), s).convert("RGB")


def tira(figs, s=4, hueco=8):
    al = max(f.shape[0] for f in figs)
    o = np.full((al + 8, sum(f.shape[1] + hueco for f in figs) + hueco), AZUL, np.uint8)
    x = hueco
    for f in figs:
        d = o[4 + al - f.shape[0]:4 + al, x:x + f.shape[1]]
        d[f != 255] = np.where(f == 1, 1, 15)[f != 255]
        x += f.shape[1] + hueco
    return dibuja(o, s)


def con_puertas(v, sitios, letra):
    """La vista con un marco en cada puerta"""
    o = dibuja(v)
    d = ImageDraw.Draw(o)
    for que, x, n in sitios:
        d.rectangle((x - 4, 46, x + 34, 97), outline=COLOR[que], width=2)
        d.text((x + 15, 34), LETRA.get(que, str(n)), fill=COLOR[que], font=letra, anchor="ma", stroke_width=2, stroke_fill=(0, 0, 0))
    return o


def plano():
    """La ciudad vista desde arriba: calles, barrios y puertas"""
    L = 84
    o = Image.new("RGB", (F.COLUMNAS * L, F.FILAS * L), (92, 74, 40))
    d, f1, f2 = ImageDraw.Draw(o), ImageFont.load_default(13), ImageFont.load_default(15)
    calle, m = (233, 207, 130), 28
    for r in range(1, F.FILAS + 1):
        for c in range(1, F.COLUMNAS + 1):
            x, y, s = (c - 1) * L, (r - 1) * L, F.salidas(c, r)
            d.rectangle((x + m, y + m, x + L - m, y + L - m), fill=calle)
            for q, z in (("este", (x + m, y + m, x + L, y + L - m)), ("oeste", (x, y + m, x + L - m, y + L - m)), ("norte", (x + m, y, x + L - m, y + L - m)), ("sur", (x + m, y + m, x + L - m, y + L))):
                if s[q]:
                    d.rectangle(z, fill=calle)
    for c in (0, 3, 6, 9, 12):
        d.line((c * L, 0, c * L, o.height), fill=(180, 60, 40), width=2)
    for r in (0, 3, 6, 9):
        d.line((0, r * L, o.width, r * L), fill=(180, 60, 40), width=2)
    for k, (c, r, norte, x, que, n) in enumerate(F.puertas()):
        cx, cy = (c - 1) * L, (r - 1) * L                     # la puerta al norte cae en la acera de arriba; la del oeste, en la de la izquierda
        a, b = (cx + 6 + x * (L - 12) // 256, cy + 11) if norte else (cx + 11, cy + L - 6 - x * (L - 12) // 256)
        d.ellipse((a - 8, b - 8, a + 8, b + 8), fill=COLOR[que], outline=(0, 0, 0))
        d.text((a, b), LETRA.get(que, str(n)), fill=(0, 0, 0), font=f1, anchor="mm")
    for k in range(12):
        d.text((k % 4 * 3 * L + 1.5 * L, k // 4 * 3 * L + 1.5 * L), F.barrio(k), fill=(255, 255, 255), font=f2, anchor="mm", stroke_width=3, stroke_fill=(120, 30, 20))
    return o


def main(d):
    os.makedirs(d, exist_ok=True)

    def pon(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        if not n.startswith("calle_"):
            print("%-24s %s" % (n, im.size), flush=True)
    letra = ImageFont.load_default(14)
    pon("pantalla_carga", dibuja(F.pantalla_carga(), 2))
    pon("pantalla_final", dibuja(F.pantalla_final(), 2))
    pon("plano", plano())
    P = F.puertas()
    todo = {}
    for r in range(1, F.FILAS + 1):
        for c in range(1, F.COLUMNAS + 1):
            for norte in (True, False):
                im = con_puertas(F.vista(F.ficha(c, r, 0 if norte else 1)[1]), [(q, x, n) for a, b, z, x, q, n in P if (a, b, z) == (c, r, norte)], letra)
                todo[c, r, norte] = im
                pon("calle_%d_%d_%s" % (c, r, "n" if norte else "o"), im)
    o = Image.new("RGB", (F.COLUMNAS * 256, F.FILAS * 172), (16, 16, 32))
    for (c, r, norte), im in todo.items():
        if norte:
            o.paste(im, ((c - 1) * 256, (r - 1) * 172))
    pon("al_norte", o)
    pon("al_norte_peq", o.resize((o.width // 3, o.height // 3), Image.LANCZOS))
    o = Image.new("RGB", (F.FILAS * 256, F.COLUMNAS * 172), (16, 16, 32))
    for (c, r, norte), im in todo.items():
        if not norte:
            o.paste(im, ((F.FILAS - r) * 256, (c - 1) * 172))
    pon("al_oeste", o)
    pon("al_oeste_peq", o.resize((o.width // 3, o.height // 3), Image.LANCZOS))
    pon("de_noche", dibuja(F.vista(F.ficha(2, 1, 0)[1], True), 2))
    for n, a in (("armeria", 0xCFBA), ("meson_1", 0xCFC0), ("meson_2", 0xCFC6)):
        pon(n, dibuja(F.vista(F.M[a:a + 6]), 2))
    for k in range(5):
        pon("casa_%d" % k, dibuja(F.vista(F.M[0xD4DC + 6 * k:0xD4E2 + 6 * k])))
    for n, a in F.FIGURAS.items():
        pon(n, tira([F.figura(x) for x in a]))
    pon("tiesto_roto", tira([F.figura(a, 3, 24) for a in (0x6405, 0x6495, 0x6525)]))
    pon("disparos", tira([F.figura(0x65B5, 2, 16), F.figura(0x68B5, 1, 8), F.figura(0x69A5, 3, 16)]))
    pon("armas", dibuja(np.hstack([np.pad(np.where(F._bits(F.M[a:a + 32 * w], w), 7, 1), ((4, 4), (4, 4)), constant_values=1) for a, w in ((0x6905, 2), (0x68C5, 2), (0x6945, 3))]), 4))
    pon("consejos", dibuja(np.hstack([np.pad(np.where(F._bits(F.M[a:a + 128], 4), 15, 1), ((2, 2), (3, 3)), constant_values=1) for a in range(0x6635, 0x6835, 0x80)]), 3))
    pon("en_la_ventana", dibuja(np.hstack([np.pad(np.where(F._bits(F.M[a:a + 128], 4), 1, 11), ((2, 2), (3, 3)), constant_values=1) for a in (0x6A05, 0x6A85, 0x6B05)]), 4))


if __name__ == "__main__":
    main(sys.argv[1])
