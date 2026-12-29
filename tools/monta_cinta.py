#!/usr/bin/env python3
"""La cinta (TSX), en las dos direcciones.

  prepara   de los bloques a los binarios que se desensamblan, cada uno en la direccion donde carga y se ejecuta:
              topo.raw      0x9470  la presentacion de Topo Soft
              cargador.raw  0xDAC0  busca la RAM y se muda
              lector.raw    0x2000  lo que se muda: lee los cuatro bloques y salta al juego
              paginas.raw   0xDBD6  las rutinas que cambian las ranuras
              ranuras.raw   0xC350  busca la RAM; una parte se copia a 0xAFC8
              pantalla.raw  0x88B8  la pantalla de carga y lo que la pinta
              base.raw      0x50A0
              juego.raw     0x8000  dos bloques seguidos, con entrada en 0x89AD
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta.json a la cinta entera, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "892579364787c8bef44ed5c5ef4163d2c286ac6e17c5845b0487ac04f2130279"
NOMBRES = {6: b"\xEA" * 10 + b"TUAREG", 8: b"\xD0" * 10 + b"LOGOTO", 10: b"\xD0" * 10 + b"LOAD  ", 12: b"\xD0" * 10 + b"TEST  "}
BINS = {9: (("topo",), struct.pack("<HHH", 0x9470, 0xA50D, 0x9470)), 11: (("cargador", "lector", "paginas"), struct.pack("<HHH", 0xDAC0, 0xDC1B, 0xDAC0)), 13: (("ranuras",), struct.pack("<HHH", 0xC350, 0xC44C, 0xC350))}
CORTES = {"cargador": (0, 0x1A), "lector": (0x1A, 0x116), "paginas": (0x116, 0x15C)}
BASIC = {7: "autoejecutable.bas"}
BLOQUES = {14: "pantalla", 15: "base", 16: "juego", 17: "juego"}
TROZOS = {16: (0, 0x3CC0), 17: (0x3CC0, 0x7982)}               # lo de juego.raw que va en cada bloque


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques():
    """{numero de bloque del TSX: datos}, los que llevan"""
    return {n: lee(W, "cinta", "block%02d.raw" % n) for n in range(6, 18)}


def cierra(marca, d):
    """Un bloque como los del Spectrum: la marca, los datos y el XOR de todo."""
    x = marca
    for v in d:
        x ^= v
    return bytes([marca]) + d + bytes([x])


def prepara():
    b, sale = bloques(), {}
    for n, x in NOMBRES.items():
        assert b[n] == x, n
    for n, (ms, cab) in BINS.items():
        assert b[n][:6] == cab, ms
        for m in ms:
            x, y = CORTES.get(m, (0, None))
            sale[m] = b[n][6:][x:y]
    for n, m in BLOQUES.items():
        assert b[n] == cierra(0xFF, b[n][1:-1]), n
        sale[m] = sale.get(m, b"") + b[n][1:-1]
    for m, d in sale.items():
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            f.write(d)


def monta(d):
    def r(m):
        return lee(d, m + ".bin")
    datos = dict(NOMBRES)
    datos.update({n: cab + b"".join(r(m) for m in ms) for n, (ms, cab) in BINS.items()})
    for n, f in BASIC.items():
        with open(os.path.join(RAIZ, "src", f), encoding="ascii") as h:
            datos[n] = (h.read().rstrip("\n").replace("\n", "\r\n").encode("ascii") + b"\r\n").ljust(256, b"\x1A")
    datos.update({n: cierra(0xFF, r(m)[slice(*TROZOS.get(n, (0, None)))]) for n, m in BLOQUES.items()})
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), datos.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        elif b["id"] == 0x10:
            head += struct.pack("<H", len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  la cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
