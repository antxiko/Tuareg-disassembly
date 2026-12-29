"""Los formatos del juego, leidos de los binarios de work/: la ciudad, sus bloques, las figuras y las listas de sitios."""
import os

try:
    import numpy as np
except ImportError:                                           # los tests del listado solo leen tablas
    np = None

W = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "work")
M = bytearray(65536)                                          # la memoria, como queda al cargar
for _m, _o in (("base", 0x50A0), ("juego", 0x8000)):
    with open(os.path.join(W, _m + ".raw"), "rb") as _f:
        _d = _f.read()
    M[_o:_o + len(_d)] = _d
CIUDAD, CASAS_POR_DENTRO, COLUMNAS, FILAS = 0xCFCC, 0xD4DC, 12, 9
CASAS, HOTELES, COMIDAS, ARMERIAS = 0x50A0, 0xCF44, 0xCF62, 0xCF7B
DERECHA, IZQUIERDA, ARRIBA, ABAJO = 1, 2, 4, 8


def w(a):
    return M[a] | M[a + 1] << 8


def ficha(col, fila, mira):
    """Los seis bytes de un cruce, de 1 a 12 y de 1 a 9: cuatro fachadas, el suelo y las salidas. mira 0, al este-oeste; 1, la otra mitad"""
    a = CIUDAD + (fila - 1) * 144 + (col - 1) * 6 + 72 * mira
    return a, bytes(M[a:a + 6])


def _bits(b, n):
    return np.unpackbits(np.frombuffer(bytes(b), np.uint8).reshape(-1, n), axis=1)


def bloque(n, lado, base, bytes_):
    a = base + n * bytes_
    p = _bits(M[a:a + lado * lado // 8], lado // 8)
    c = np.frombuffer(bytes(M[a + lado * lado // 8:a + bytes_]), np.uint8).reshape(lado // 8, lado // 8)
    return p, c


def grande(n):
    """32 x 32 puntos y 4 x 4 colores"""
    return bloque(n, 32, 0xADCC, 144)


def chico(n):
    """16 x 16 puntos y 2 x 2 colores"""
    return bloque(n, 16, 0xCC2C, 36)


def figura(a, ancho=3, alto=40):
    """En cada linea, la mascara y luego el dibujo. 1 dibujo, 0 fondo, 255 transparente"""
    d = np.frombuffer(bytes(M[a:a + 2 * ancho * alto]), np.uint8).reshape(alto, 2, ancho)
    m, p = np.unpackbits(d[:, 0], axis=1), np.unpackbits(d[:, 1], axis=1)
    return np.where(p, 1, np.where(m, 255, 0)).astype(np.uint8)


def de_noche(c):
    """0x8029: de noche, cada byte de color sale de una tabla, segun su papel"""
    return M[0x8019 + (c & 15)]


def fachada(n):
    """Dos bloques grandes de ancho por tres de alto: 96 x 64 puntos y 12 x 8 colores"""
    a = 0xCCE0 + 6 * n
    b = [grande(M[a + k]) for k in range(6)]
    return tuple(np.vstack([np.hstack([b[2 * f][q], b[2 * f + 1][q]]) for f in range(3)]) for q in (0, 1))


def vista(datos, noche=False):
    """256 x 160 desde los seis bytes de un cruce o de una casa por dentro"""
    p, c = np.zeros((160, 256), np.uint8), np.full((20, 32), 0x47, np.uint8)
    for k in range(4):
        q, t = fachada(datos[k])
        p[:96, 64 * k:64 * k + 64], c[:12, 8 * k:8 * k + 8] = q, t
    for k in range(16):
        q, t = chico(M[0x893D + 16 * datos[4] + k])
        p[144:, 16 * k:16 * k + 16], c[18:, 2 * k:2 * k + 2] = q, t
    if noche:
        c = np.array([de_noche(x) for x in range(256)], np.uint8)[c]
    c[12:18] = 0x14 if noche else 0x1B
    if not datos[5] & DERECHA:
        c[12:18, 20:] = 0x11
    if not datos[5] & IZQUIERDA:
        c[12:18, :16] = 0x11
    c = np.repeat(np.repeat(c, 8, 0), 8, 1)
    return np.where(p, c >> 4, c & 15).astype(np.uint8)


def salidas(c, r):
    """Hacia donde se puede ir desde un cruce: a los lados de cada vista. Al norte, la derecha es el este; al oeste, el norte"""
    n, o = ficha(c, r, 0)[1][5], ficha(c, r, 1)[1][5]
    return {"este": bool(n & DERECHA), "oeste": bool(n & IZQUIERDA), "norte": bool(o & DERECHA), "sur": bool(o & IZQUIERDA)}


def giros(c, r):
    """Lo que dicen las esquinas de cada vista: si por el fondo y por delante sigue la calle"""
    n, o = ficha(c, r, 0)[1][5], ficha(c, r, 1)[1][5]
    return {"norte": bool(n & ARRIBA), "sur": bool(n & ABAJO), "oeste": bool(o & ARRIBA), "este": bool(o & ABAJO)}


def puertas():
    """[(columna, fila, si se ve mirando al norte, puerta, que es, numero de casa o precios)]"""
    o = []
    for que, a, n, t in (("posada", HOTELES, 6, 5), ("meson", COMIDAS, 5, 5), ("armeria", ARMERIAS, 9, 7), ("casa", CASAS, 47, 9)):
        for k in range(n):
            s = M[a + t * k:a + t * k + t]
            o.append((s[0], s[1], s[2] == 0x80, s[3], que, k + 1 if que == "casa" else tuple("%02x" % x for x in s[4:])))
    return o


def barrio(k):
    return bytes(M[0x8394 + 7 * k:0x8399 + 7 * k]).decode()


def _pantalla(p, c, t):
    p = np.unpackbits(np.frombuffer(bytes(p), np.uint8).reshape(768, 8, 1), axis=2)
    c = np.frombuffer(bytes(c), np.uint8).reshape(768, 1, 1)
    if t is not None:
        t = np.frombuffer(bytes(t), np.uint8)
        c = np.where(c, t[c & 7 | c >> 3 & 8] << 4 | t[c >> 3 & 15], 0x11)
    i = np.where(p, c >> 4, c & 15)
    return np.where(i == 0, 1, i).reshape(24, 32, 8, 8).transpose(0, 2, 1, 3).reshape(192, 256)


def pantalla_carga():
    with open(os.path.join(W, "pantalla.raw"), "rb") as f:
        d = f.read()
    o = 0x88B8
    return _pantalla(d[0x8992 - o:0xA192 - o], d[0xA192 - o:0xA492 - o], d[0x8951 - o:0x8961 - o])


def pantalla_final():
    return _pantalla(M[0xDE82:0xF682], M[0xF682:0xF982], None)


FIGURAS = {"tuareg": (0x70D3, 0x71C3, 0x72B3, 0x73A3), "tuareg_de_frente": (0x7493, 0x7583, 0x7673), "tuareg_de_espaldas": (0x7763, 0x7853, 0x7943), "vecino": (0x7A33, 0x7B23, 0x7C13), "confidente": (0xDB8A, 0xDC7A, 0xDD6A), "ladron": (0xD6DA, 0xD5EA, 0xD7CA, 0xD4FA), "guardian": (0xD8BA, 0xD9AA, 0xDA9A)}
