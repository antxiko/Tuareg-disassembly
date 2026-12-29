"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402

ORG = {"topo": 0x9470, "cargador": 0xDAC0, "lector": 0x2000, "paginas": 0xDBD6, "ranuras": 0xC350, "pantalla": 0x88B8, "base": 0x50A0, "juego": 0x8000}
CODIGO = list(ORG)


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)
        finally:
            shutil.rmtree(d)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_el_liston(self):
        """El de la serie: 40 % de instrucciones comentadas como minimo, y 0 rutinas flojas."""
        import subprocess
        for m in CODIGO:
            t = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True, check=True).stdout
            self.assertGreaterEqual(float(re.search(r"([0-9.]+) %\s*$", t)[1]), 40.0, m)
            self.assertRegex(t, r"---- 0 rutinas por debajo del 10 %")

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla"."""
        import contexto
        for m in CODIGO[1:]:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; TUAREG - MSX \(Topo Soft\) - ")

    def test_nada_de_mas(self):
        self.assertEqual({os.path.basename(x)[:-4] for x in glob.glob(os.path.join(RAIZ, "src", "*.asm"))}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["guillermo" + " tell", "living" + "stone", "last" + " mission", "goo" + "dy", "gonz" + "zalezz", "cor" + "sarios", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    LADOS = {"este": (1, 0, "oeste"), "oeste": (-1, 0, "este"), "norte": (0, -1, "sur"), "sur": (0, 1, "norte")}

    def vecino(self, c, r, k):
        x, y, _v = self.LADOS[k]
        return (c - 1 + x) % 12 + 1, (r - 1 + y) % 9 + 1

    def test_las_calles_van_y_vuelven(self):
        for c in range(1, 13):
            for r in range(1, 10):
                for k, si in F.salidas(c, r).items():
                    if si:
                        self.assertTrue(F.salidas(*self.vecino(c, r, k))[self.LADOS[k][2]], (c, r, k))

    def test_se_llega_a_los_108_cruces(self):
        vistos, cola = {(11, 8)}, [(11, 8)]
        while cola:
            a = cola.pop()
            for k, si in F.salidas(*a).items():
                n = self.vecino(*a, k)
                if si and n not in vistos:
                    vistos.add(n)
                    cola.append(n)
        self.assertEqual(len(vistos), 108)

    def test_las_puertas(self):
        q = [p[4] for p in F.puertas()]
        self.assertEqual([q.count(x) for x in ("posada", "meson", "armeria", "casa")], [6, 5, 9, 47])

    def test_la_gente(self):
        t = [F.M[0x5303 + 10 * k] for k in range(182)]
        self.assertEqual([t.count(x) for x in (1, 5, 3, 4, 2)], [48, 48, 12, 45, 29])

    def test_dos_casas_sin_guardian(self):
        """prepara_a_la_gente (0xA772) pone 45 guardianes y hay 47 casas"""
        self.assertIn(b"\x0e\x2d", crudo("juego")[0xA780 - 0x8000:0xA7A0 - 0x8000])


if __name__ == "__main__":
    unittest.main()
