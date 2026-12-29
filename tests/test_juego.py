"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

import numpy as np

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402

CASA = 20                                                     # la 21: columna 5, fila 5


def cruce(c, r, norte=True, x=0x50):
    g = P.partida(CASA)
    P.sin_gente(g)
    P.cruce(g, c, r, norte, x, 0x50)
    P.sin_gente(g)
    return g


def entra(lista, k, n, hora, energia=5):
    g = E.delante(lista, k, n, hora, CASA)
    g.mem[P.ENERGIA] = energia
    g.pulsa("Q")
    P.cuadros(g, 200)
    g.pulsa()
    return g


class Sitios(unittest.TestCase):
    def test_como_se_empieza(self):
        g = P.partida(CASA)
        self.assertEqual((P.dinero(g), P.hora(g), g.mem[P.ENERGIA], g.mem[P.ARMA], g.mem[P.DISPAROS]), (400, "10:00", 24, 0xF0, 0x40))
        for casa, sitio in ((0, (11, 8)), (46, (1, 8)), (30, (11, 1)), (40, (1, 1))):   # siempre en la otra punta
            g = P.menu()
            a = F.CASAS + 9 * casa
            g.pon(P.CASA, [a & 255, a >> 8])
            g.llama(0x9256)
            self.assertEqual(tuple(g.mem[P.CRUCE:P.CRUCE + 2]), sitio, casa)

    def test_posada(self):
        """Antes de las ocho; cobra, y tres de energia por hora"""
        g = entra(F.HOTELES, 0, 5, 0x02)
        P.cuadros(g, 600)
        self.assertEqual((P.dinero(g), g.mem[P.HORA]), (360, 8))
        self.assertGreaterEqual(g.mem[P.ENERGIA], 22)
        g = entra(F.HOTELES, 0, 5, 0x12)
        self.assertEqual(P.dinero(g), 400)

    def test_meson(self):
        """Solo a las 14; doce de energia, y dan las 15"""
        g = entra(F.COMIDAS, 0, 5, 0x14)
        P.cuadros(g, 300)
        self.assertEqual((P.dinero(g), g.mem[P.ENERGIA], g.mem[P.HORA]), (370, 17, 0x15))
        self.assertEqual(P.dinero(entra(F.COMIDAS, 0, 5, 0x13)), 400)

    def test_armeria(self):
        g = entra(F.ARMERIAS, 0, 7, 0x12)
        P.toca(g, "E", n=6, luego=40)
        P.toca(g, "C", n=10, luego=120)
        self.assertEqual((P.dinero(g), g.mem[P.ARMA], g.mem[P.DISPAROS]), (330, 0xE0, 0x10))
        g = entra(F.ARMERIAS, 0, 7, 0x21)
        P.cuadros(g, 60)
        self.assertEqual(g.mem[P.HORA], 0x21)
        self.assertEqual(g.mem[P.ARMA], 0xF0)


class Gente(unittest.TestCase):
    def consejo(self, c, r, enfadado=False, giro=0):
        g = cruce(c, r)
        P.cuadros(g, 1 + giro)
        g.pon(0x88EF, [giro * 73 & 255, giro * 5 & 31])
        E.persona(g, 0, 5, c, r, True, 0x50, 0x50, enfadado=enfadado)
        p = P.cuadros(g, 60, 0x9E91, 0x9EA0, 0x9EC4)
        return {0x6635: "norte", 0x66B5: "sur", 0x6735: "oeste", 0x67B5: "este"}.get(g.z.h << 8 | g.z.l) if p in (0x9E91, 0x9EA0) else None, 400 - P.dinero(g)

    def test_los_confidentes_dicen_la_verdad(self):
        for (c, r), dice in (((5, 1), "sur"), ((5, 9), "norte"), ((11, 5), "oeste"), ((1, 5), "este"), ((2, 1), "sur")):
            self.assertEqual(self.consejo(c, r), (dice, 10), (c, r))

    def test_en_su_barrio_mienten(self):
        """Lo mismo da hacia donde este: dicen cualquier cosa, o nada"""
        self.assertGreaterEqual(len({self.consejo(4, 6, True, k)[0] for k in range(60)}), 4)

    def test_en_su_cruce_cobran_y_callan(self):
        g = cruce(5, 5)
        E.persona(g, 0, 5, 5, 5, True, 0x50, 0x50, enfadado=True)
        P.cuadros(g, 8)
        self.assertEqual((g.mem[0x88C4], P.dinero(g)), (0, 380))                  # diez cada vez que lo tocas

    def test_el_barrio_de_zoraida_esta_enfadado(self):
        g = P.partida(CASA)
        e = {g.mem[P.GENTE + 10 * k + 8] & 15 for k in range(182) if g.mem[P.GENTE + 10 * k + 8] & 0x10}
        self.assertEqual(e, {1 | 1 << 2})                     # el segundo de la fila del medio

    def test_vecino_y_ladron(self):
        g = cruce(2, 1)
        E.persona(g, 0, 1, 2, 1, True, 0x50, 0x50, dinero=0x37)
        P.cuadros(g, 30)
        self.assertEqual(P.dinero(g), 437)
        self.assertTrue(any(g.mem[P.GENTE + 10 * k + 8] & 0x1F == 0x18 for k in range(182)))   # y su barrio se enfada
        g = cruce(2, 1)
        E.persona(g, 0, 3, 2, 1, True, 0x50, 0x50)
        P.cuadros(g, 30)
        self.assertEqual(g.mem[P.ARMA], 0)

    def test_un_disparo_quita_cuatro(self):
        g = cruce(2, 1)
        e = g.mem[P.ENERGIA]
        g.pon(P.DISPARAN, [0xF0, 0x40, 0x64, 8])
        P.cuadros(g, 60)
        self.assertEqual(e - g.mem[P.ENERGIA], 4)


class Final(unittest.TestCase):
    def dentro(self):
        g = E.delante(F.CASAS, CASA, 9, 0x12)
        g.pulsa("Q")
        P.cuadros(g, 170)
        g.pulsa()
        self.assertTrue(g.mem[P.MODO] & 0x20)
        return g

    def test_los_cuatro(self):
        g = self.dentro()
        for k in range(3):
            g.mem[P.DENTRO + 10 * k] = 0
        self.assertIsNone(P.cuadros(g, 100, P.FINAL))
        g.mem[P.DENTRO + 30] = 0
        P.hasta(g, P.FINAL, 100)

    def test_tres_dias(self):
        g = P.partida(CASA)
        g.mem[P.DIA], g.mem[P.HORA], g.mem[P.MINUTO] = 1, 0x23, 0x58
        self.assertIsNone(P.cuadros(g, 300, P.ESPERA_FIN))
        g.mem[P.HORA], g.mem[P.MINUTO] = 0x23, 0x58
        P.hasta(g, P.ESPERA_FIN, 600)


class Escondite(unittest.TestCase):
    def test_cambia_solo_en_el_menu(self):
        g = P.menu()
        vistas = set()
        for _ in range(4000):
            P.cuadros(g, 1)
            vistas.add(g.w(P.CASA))
        self.assertGreater(len(vistas), 10)
        self.assertTrue(all((a - F.CASAS) % 9 == 0 and a < F.CASAS + 47 * 9 for a in vistas))

    def test_la_de_pruebas(self):
        g = P.partida(CASA)
        g.mem[P.OCULTA] = 0
        P.cuadros(g, 60)
        self.assertEqual(bytes(g.mem[0x7D89:0x7D8E]), b"05 05")


class Ciudad(unittest.TestCase):
    def test_punto_a_punto(self):
        """Las 216 vistas, contra lo que monta el juego en la memoria"""
        g = P.partida(CASA)
        for norte in (True, False):
            for r in range(1, 10):
                for c in range(1, 13):
                    a, b = F.ficha(c, r, 0 if norte else 1)
                    g.pon(P.FICHA, [a & 255, a >> 8])
                    g.z.sp, g.z.pc = 0x6BCB, 0x8A2A
                    g.hasta_pc(0x8A30)
                    p = np.unpackbits(np.frombuffer(bytes(g.mem[0x3A20:0x4E20]), np.uint8).reshape(160, 32), axis=1)
                    k = np.repeat(np.repeat(np.frombuffer(bytes(g.mem[0x4E20:0x50A0]), np.uint8).reshape(20, 32), 8, 0), 8, 1)
                    self.assertTrue((np.where(p, k >> 4, k & 15) == F.vista(b)).all(), (c, r, norte))


if __name__ == "__main__":
    unittest.main()
