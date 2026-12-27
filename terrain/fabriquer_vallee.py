"""Fabrique la Vallée des Golems : relief, chemin, rochers, structures gravées, Grande Pierre, Atelier.

    python fabriquer_vallee.py [--graine 15] [--sans-monde]

Écrit ../monde (jamais par-dessus un monde existant), ../images/plan.png et un terrain.npz de travail à côté du dépôt.
Change GRAINE pour une autre répartition des pierres, NOMBRES pour en avoir plus ou moins.
"""
import argparse
import json
from pathlib import Path

import numpy as np
from PIL import Image
from scipy import ndimage as ni

from formes import ALLUMEE, MATIERES, Chantier, rot
from monde import ecrire_monde
from runes import PETITES, RUNES, agrandir, cadre, mot

ICI = Path(__file__).resolve().parent.parent
N, NY, BASE, C = 350, 216, 100, 175
SOL = ["cobblestone", "mossy_cobblestone", "grass_block", "moss_block"]
DESSOUS = ["smooth_basalt", "cobbled_deepslate", "deepslate", "tuff", "stone", "andesite"]
DEPART, PORTE, COEUR = 134, -78, -128                       # position en z du départ, de la porte et de la Grande Pierre
PLEINES = "BCFGHIJLMNPRTUWXY"                              # les signes les plus lisibles de loin
CLAIRIERES = [(18, 22), (-62, 18)]                          # (z, élargissement)
ATELIER = (C - 112, C + 48)                                 # le bâtiment des Graveurs, sur le versant ouest
MOTS = ["GOLEM", "PIERRE", "DORS", "VEILLE", "COEUR", "RUNE", "SOUFFLE", "GARDIEN", "ARGILE", "EVEIL", "ROC", "MARCHE", "SILENCE", "TERRE", "NOM", "SERMENT"]
NOMBRES = {                                                 # combien de petites, de moyennes, de géantes
    "obelisque": (2, 2, 1), "stele": (3, 2, 1), "cube": (3, 2, 1), "anneau": (1, 1, 1), "sphere": (2, 1, 0), "pyramide": (1, 1, 1), "renversee": (0, 1, 1),
    "cairn": (1, 1, 1), "orgues": (1, 1, 0), "triangle": (1, 0, 1), "trilithe": (1, 1, 0), "octaedre": (1, 1, 1), "colonne": (1, 2, 0), "prisme": (2, 1, 1)}
COULEURS = {"air": (120, 170, 220), "grass_block": (104, 142, 62), "moss_block": (88, 110, 44), "moss_carpet": (88, 110, 44), "dirt": (134, 96, 67), "mossy_cobblestone": (110, 121, 94), "cobblestone": (127, 127, 127), "stone": (125, 125, 125),
            "andesite": (136, 136, 137), "tuff": (108, 109, 102), "deepslate": (80, 80, 82), "cobbled_deepslate": (77, 77, 80), "smooth_basalt": (72, 72, 78), "stone_bricks": (122, 121, 122), "cracked_stone_bricks": (116, 115, 116),
            "mossy_stone_bricks": (115, 121, 105), "chiseled_stone_bricks": (112, 111, 112), "polished_andesite": (132, 135, 134), "smooth_stone": (158, 158, 158), "polished_deepslate": (72, 72, 73), "deepslate_bricks": (68, 68, 69),
            "cracked_deepslate_bricks": (64, 64, 65), "chiseled_deepslate": (54, 54, 55), "deepslate_tiles": (48, 48, 49), "polished_tuff": (97, 104, 99), "tuff_bricks": (98, 103, 95), "chiseled_tuff_bricks": (88, 94, 86),
            "polished_basalt": (88, 88, 92), "polished_blackstone": (53, 48, 56), "calcite": (223, 224, 220), "polished_diorite": (200, 200, 202), "diorite": (188, 188, 189), "amethyst_block": (133, 97, 191), "pearlescent_froglight": (250, 226, 242),
            "white_stained_glass": (255, 255, 255), "pink_stained_glass": (240, 130, 170), "purple_stained_glass": (127, 63, 178), "magenta_stained_glass": (178, 76, 216)}


def bruit(forme, echelle, graine, octaves=3):
    r, out, a, t = np.random.default_rng(graine), np.zeros(forme), 1., 0.
    for o in range(octaves):
        e = echelle / 2 ** o
        g = r.standard_normal([int(np.ceil(n / e)) + 4 for n in forme])
        out += a * ni.map_coordinates(g, np.meshgrid(*[np.arange(n) / e + 1 for n in forme], indexing="ij"), order=3, mode="nearest")
        t += a * a
        a *= .5
    return out / np.sqrt(t) / .62


pas = lambda x: np.clip(x, 0, 1) ** 2 * (3 - 2 * np.clip(x, 0, 1))
def vallee(z):
    """Milieu de la vallée pour chaque z : un S dont les bouts sont alignés, pour voir le Cœur dès le départ."""
    return 25 * np.sin(np.pi * 2 * (100 - z) / 228.) * pas((112 - z) / 40) * pas((z + 136) / 40)


def contour(g):
    P = int(N * 1.26)
    c = np.arange(P) - P / 2 + .5
    Z, X = np.meshgrid(c, c, indexing="ij")
    n1, n2 = bruit((P, P), N * .3, g + 1, 1), bruit((P, P), N * .125, g + 2, 2)
    ax = az = N * .49
    ox = oz = 0.
    for _ in range(60):
        m = 1 - (np.abs((X - ox) / ax) ** 2.7 + np.abs((Z - oz) / az) ** 2.7) ** (1 / 2.7) + .06 * n1 + .034 * n2 > 0
        for flou in (0, 5):
            m = ni.gaussian_filter(m.astype(float), flou) > .5 if flou else m
            l, _ = ni.label(m)
            m = l == l[P // 2, P // 2]
        m = ni.binary_fill_holes(m)
        z, x = np.where(m)
        lx, lz = np.ptp(x) + 1, np.ptp(z) + 1
        mx, mz = (x.min() + x.max() + 1) / 2 - P / 2, (z.min() + z.max() + 1) / 2 - P / 2
        if abs(lx - N) <= 2 and abs(lz - N) <= 2 and abs(mx) < 1.5 and abs(mz) < 1.5:
            break
        ax, az, ox, oz = ax * (1 + (N / lx - 1) * .35), az * (1 + (N / lz - 1) * .35), ox - mx * .35, oz - mz * .35
    m = m[z.min():z.max() + 1, x.min():x.max() + 1]
    return m[(np.arange(N) * lz // N)[:, None], (np.arange(N) * lx // N)[None]]


# ============================================================ le relief
def relief(g):
    m = contour(g)
    d = ni.distance_transform_edt(np.pad(m, 1))[1:-1, 1:-1]
    Z, X = np.meshgrid(np.arange(N) - C, np.arange(N) - C, indexing="ij")
    ecart = X - vallee(Z)                                                      # négatif : versant ouest, positif : versant est
    large = 21 + 4 * bruit((N, N), 40, g + 20, 2) + sum(e * np.exp(-((Z - z) / 26.) ** 2) for z, e in CLAIRIERES)
    monte = np.clip((np.abs(ecart) - large) / 88, 0, 1.2)
    pente = np.where(ecart < 0, 25, 35) * (1 + .22 * bruit((N, N), 75, g + 21, 2))
    h = BASE + pente * (1 - np.exp(-2.1 * monte)) / (1 - np.exp(-2.1)) + (2.6 * bruit((N, N), 58, g + 3) + 1.1 * bruit((N, N), 22, g + 4, 2)) * (.25 + .75 * np.clip(monte * 4, 0, 1))
    h += 17 * pas((Z - 92) / 40) * np.exp(-(ecart / 60) ** 2) + 3 * pas((-88 - Z) / 25)       # le départ domine la vallée, le Cœur est sur une butte
    for z0, r, f in [(CLAIRIERES[0][0], 21, 1), (COEUR, 25, 1), (DEPART, 7, 1)]:              # sols à plat
        x0 = vallee(z0)
        q = np.hypot(X - x0, Z - z0)
        niveau = np.median(h[q < r])
        h += (niveau - h) * pas((r + 14 - q) / 14) * f
    h -= 7.5 * np.clip((13 + 4 * bruit((N, N), 25, g + 5, 2) - d) / 13, 0, 1.12) ** 2
    haut = np.where(m, ni.median_filter(np.round(h).astype(int), 5), 0)
    ep = 4 + (17 * (1 - np.exp(-d / 5)) + 58 * (1 - np.exp(-np.clip(d - 8, 0, None) / 46))) * (1 + np.clip(.17 * bruit((N, N), 46, g + 6), -.3, .3)) + 9 * (1 - np.abs(bruit((N, N), 30, g + 7, 2))) * np.clip(d / 25, 0, 1)
    bas = np.maximum(np.round(np.minimum(haut, BASE + 12) - np.clip(ni.gaussian_filter(ep, 1.2), 3, None)).astype(int), 8)
    return m, d, haut, bas, X, Z, ecart, large


def sentier(z):
    """Le chemin serpente un peu dans le fond de la vallée."""
    return vallee(z) + 5 * np.sin(z / 13.) * pas((np.abs(z - CLAIRIERES[0][0]) - 12) / 16) * pas((z - COEUR - 24) / 20)


def peindre(V, noms, m, d, haut, bas, X, Z, g):
    r, I = np.random.default_rng(g), {b: i for i, b in enumerate(noms)}
    Y = np.arange(NY)[:, None, None]
    plein = (Y <= haut) & (Y >= bas) & m
    q = np.clip(((bruit((NY, N, N), 34, g + 8, 2) + (Y - 70) * .012 + 1.5) / 3 * len(DESSOUS) + r.uniform(-.28, .28, V.shape)).astype(int), 0, len(DESSOUS) - 1)
    V[plein] = np.array([I[b] for b in DESSOUS])[q][plein]
    V[plein & (haut - Y <= 3)] = I["dirt"]
    veines = np.minimum(np.abs(bruit((N, N), 33, g + 9, 1)), 1.35 * np.abs(bruit((N, N), 27, g + 10, 1)))
    gy, gx = np.gradient(ni.gaussian_filter(haut.astype(float), 2))
    raide = np.hypot(gx, gy)
    veines = veines * np.clip(1.5 - raide * 1.1, .35, 1.5)                    # la pierre affleure dans les pentes
    chemin = np.abs(X - sentier(Z)) / np.sqrt(1 + np.gradient(sentier(Z), axis=0) ** 2)
    bout = (Z < DEPART - 3) & (Z > COEUR + 20)
    largeur = 2.6 + 1.2 * bruit((N, N), 14, g + 11, 2)
    usure = np.where(bout, np.clip((chemin - largeur) / 6, 0, 1), 1)
    veines = np.minimum(veines, .02 + usure * .9) + r.normal(0, .022, (N, N))
    sol = np.array([I[b] for b in SOL])[np.digitize(veines, [.085, .19, .92])]
    marche = haut > ni.minimum_filter(np.where(m, haut, 999), footprint=np.array([[0, 1, 0], [1, 1, 1], [0, 1, 0]]))
    sol = np.where(marche & (sol == I["grass_block"]) & (bruit((N, N), 9, g + 12, 2) > -.35), I["moss_block"], sol)      # le bord des terrasses est moussu : pas de terre à nu partout
    zi, xi = np.indices((N, N))
    V[haut, zi, xi] = np.where(m, sol, 0)
    return chemin


def rochers(V, noms, haut, d, chemin, occupe, g):
    r, I, poses = np.random.default_rng(g + 50), {b: i for i, b in enumerate(noms)}, []
    for R in [7.5] * 4 + [5.5] * 9 + [4.] * 14 + [2.8] * 18 + [1.9] * 24:
        for _ in range(600):
            x, z = r.uniform(8, N - 8, 2)
            if d[int(z), int(x)] < R + 5 or chemin[int(z), int(x)] < R + 5 or occupe[int(z), int(x)] < R + 3 or any(np.hypot(x - a, z - b) < (R + c) * 1.25 + (7 if R > 4 else 3) for a, b, c in poses):
                continue
            poses.append((x, z, R))
            break
    for x, z, R in poses:
        H, e, xi_, zi_ = R * r.uniform(.95, 1.35), int(R * 1.7) + 2, int(x), int(z)
        s = haut[zi_ - 2:zi_ + 3, xi_ - 2:xi_ + 3].min()
        x0, x1, z0, z1, y0, y1 = max(0, xi_ - e), min(N, xi_ + e + 1), max(0, zi_ - e), min(N, zi_ + e + 1), s - 3, int(s + H * 1.4 + 3)
        yy, zz, xx = np.meshgrid(np.arange(y0, y1), np.arange(z0, z1), np.arange(x0, x1), indexing="ij")
        py = yy - (s + H * .3)
        pen, t = r.uniform(-.45, .45, 2), r.uniform(0, np.pi)
        px, pz = xx + .5 - x - pen[0] * py, zz + .5 - z - pen[1] * py
        qx, qz = px * np.cos(t) + pz * np.sin(t), -px * np.sin(t) + pz * np.cos(t)
        dans = np.abs(qx / (R * 1.12)) ** 3.6 + np.abs(qz / (R * 1.12 * r.uniform(.78, 1))) ** 3.6 + np.abs(py / (H * .82)) ** 3.6 < 1
        for _ in range(6):
            n = r.normal(size=3)
            n[1] = abs(n[1]) * .55
            n /= np.linalg.norm(n)
            dans &= qx / R * n[0] + qz / R * n[2] + py / (H * .75) * n[1] < r.uniform(.72, 1)
        bloc = V[y0:y1, z0:z1, x0:x1]
        neuf = dans & ((bloc == 0) | (yy >= haut[z0:z1, x0:x1][None] - 1))
        bloc[neuf] = np.where((yy - haut[z0:z1, x0:x1][None] <= 1) & (r.random(dans.shape) < .4), I["mossy_cobblestone"], I["stone"])[neuf]


# ============================================================ les formes
class Vallee(Chantier):
    chambres = []

    def sol(self, x, z, r=2):
        h = self.haut[max(0, int(z - r)):int(z + r) + 1, max(0, int(x - r)):int(x + r) + 1]
        return int(np.percentile(h[h > 0], 12))

    def signe(self):
        return RUNES[self.r.choice(list(PLEINES))]

    def faces(self, x, z, n=2):
        """Les côtés d'où l'on regarde : vers le chemin d'abord."""
        dx, dz = vallee(z - C) + C - x, 1 if self.r.random() < .5 else -1
        F = ["+x" if dx > 0 else "-x", "+z", "-z" if dz > 0 else "-x" if dx > 0 else "+x"]
        return F[:n]

    def ecrire(self, k, x, y, z, h, larg, faces, demi_haut=None, eveil=None, tolerance=2):
        """Remplit une face étroite avec une colonne de runes."""
        for f in faces:
            u = z if f[1] == "x" else x
            if larg >= 6.5 and h >= 16:
                e = 2 if larg >= 13 and h >= 34 else 1
                place = max(1, int((h + 2) // (9 * e)))
                choix = [m for m in MOTS if len(m) <= place and len(m) >= min(place, 3)] or ["".join(self.r.choice(list(PLEINES), place))]
                b = mot(str(self.r.choice(choix)), True, e=e)
            elif larg >= 6.5:
                b = mot("".join(self.r.choice(list(PLEINES), max(1, int((h + 1) // 9)))), True)
            elif larg >= 4.5:
                b = np.concatenate([np.concatenate([PETITES[i], np.zeros((2, 3), bool)]) for i in self.r.integers(0, len(PETITES), min(3, max(1, int((h + 2) // 7))))])[:-2]
            else:
                return
            self.graver(k, b, f, u, y, eveil, tolerance)

    def eclats(self, x, z, rayon, matiere, n):
        for _ in range(n):
            a, q = self.r.uniform(0, 2 * np.pi), rayon + self.r.uniform(1.5, 6)
            px, pz = x + q * np.cos(a), z + q * np.sin(a)
            if not (4 < px < N - 4 and 4 < pz < N - 4) or not self.haut[int(pz), int(px)]:
                continue
            c = self.r.uniform(.8, 1.9)
            self.boite((px, self.haut[int(pz), int(px)] + c * .5, pz), (c, c * self.r.uniform(.6, 1), c), matiere, rot(*self.r.uniform(-40, 40, 3)), erosion=0)

    def obelisque(self, x, z, t, m):
        L, H = [(7, 19), (9, 27), (13, 41)][t]
        x, z, y = int(x), int(z), self.sol(x, z, L / 2)
        p = np.arctan(L * .16 / H)
        tete = H - L * .75
        plans = [((s * np.cos(p), np.sin(p), 0), L / 2) for s in (1, -1)] + [((0, np.sin(p), s * np.cos(p)), L / 2) for s in (1, -1)]
        plans += [((s * .8, .6, 0), .6 * tete + .8 * L * .36) for s in (1, -1)] + [((0, .6, s * .8), .6 * tete + .8 * L * .36) for s in (1, -1)] + [((0, -1, 0), 6)]
        penche = rot(0, *(self.r.uniform(-7, 7, 2) if t < 2 else self.r.uniform(-2.5, 2.5, 2)))
        casse = ((0, H * self.r.uniform(.62, .8), 0), (self.r.uniform(-.5, .5), 1, self.r.uniform(-.5, .5))) if self.r.random() < .3 and t < 2 else None
        k = self.polyedre((x, y, z), (L + 6, H + 6, L + 6), plans, m, penche, casse=casse)
        h = (casse[0][1] if casse else tete) - 5
        dec = penche @ np.array([0, 3 + h / 2, 0])
        self.ecrire(k, x + round(dec[0]), y + 3 + h / 2, z + round(dec[2]), h, L * .82, ["+x", "-x", "+z", "-z"], tolerance=5)
        self.eclats(x, z, L * .7, m, 2 + 4 * bool(casse))
        return L * .7

    def stele(self, x, z, t, m):
        L, H, E = [(9, 13, 3), (13, 20, 4), (17, 27, 5)][t]
        x, z, y = int(x), int(z), self.sol(x, z, L / 2)
        long_x = self.r.random() < .5
        R = rot(0 if long_x else 90) @ rot(0, self.r.uniform(-9, 9), self.r.uniform(-5, 5))
        coupe = self.r.choice(["droit", "pointe", "biais"])
        plans = [((1, 0, 0), L / 2), ((-1, 0, 0), L / 2), ((0, 0, 1), E / 2), ((0, 0, -1), E / 2), ((0, -1, 0), 5), ((0, 1, 0), H)]
        if coupe == "pointe":
            plans += [((s * .6, .8, 0), .8 * H) for s in (1, -1)]
        if coupe == "biais":
            plans += [((.5 * self.r.choice([-1, 1]), .85, 0), .85 * H * .9)]
        k = self.polyedre((x, y, z), (L, H + 6, L), plans, m, R)
        g = max(1, (L - 3) // 7)
        lignes = max(1, int((H * (.8 if coupe != "droit" else 1) - 4) // 9))
        b = np.concatenate([np.concatenate([np.concatenate([self.signe(), np.zeros((7, 2), bool)], 1) for _ in range(g)], 1)[:, :-2] if j == 0 else
                            np.concatenate([np.zeros((2, g * 7 - 2), bool), np.concatenate([np.concatenate([self.signe(), np.zeros((7, 2), bool)], 1) for _ in range(g)], 1)[:, :-2]]) for j in range(lignes)])
        if t == 2 and self.r.random() < .5:
            b = agrandir(self.signe(), 2)
        yc = y + 2 + b.shape[0] / 2 + .5
        dec = R @ np.array([0, yc - y, 0])
        for f in (["+z", "-z"] if long_x else ["+x", "-x"]):
            self.graver(k, b, f, (x + round(dec[0])) if long_x else (z + round(dec[2])), yc, None, 5)
        self.eclats(x, z, L * .6, m, 2)
        return L * .6

    def cube(self, x, z, t, m):
        a = [3.6, 6.2, 9.6][t] * self.r.uniform(.92, 1.08)
        x, z, y = int(x), int(z), self.sol(x, z, a)
        R = rot(self.r.uniform(-20, 20) + 90 * self.r.integers(4), self.r.uniform(12, 34) * self.r.choice([-1, 1]), self.r.uniform(-18, 18))
        k = self.boite((x, y + a * .62, z), (a, a, a), m, R)
        b = agrandir(self.signe(), 2) if t == 2 else cadre(11, 9, self.signe()) if t == 1 else PETITES[self.r.integers(len(PETITES))]
        for f in ("+x", "-x", "+z", "-z"):
            self.graver(k, b, f, z if f[1] == "x" else x, y + a * .8, None, [2, 4, 7][t])
        if t:
            self.graver(k, self.signe(), "+y", x, z, None, 5)
        self.eclats(x, z, a * 1.1, m, 2 + t)
        return a * 1.25

    def anneau(self, x, z, t, m):
        R2, R1, E = [(8, 4.6, 1.6), (13, 8, 2.1), (20, 12.5, 3.1)][t]
        x, z, y = int(x), int(z), self.sol(x, z, 5)
        couche = self.r.random() < .3
        A = rot(self.r.uniform(-8, 8), 90 + self.r.uniform(14, 26), self.r.uniform(-14, 14)) if couche else rot(90 * self.r.integers(2), self.r.uniform(-10, 10), self.r.uniform(-10, 10))
        cy = y + (R2 * .25 if couche else R2 * self.r.uniform(.45, .72))

        def f(P):
            q = P @ A
            r = np.hypot(q[..., 0], q[..., 1])
            e = np.sort(np.stack([R2 - r, r - R1, E - np.abs(q[..., 2])], -1), -1)
            return e[..., 0] > 0, e[..., 1] < 1.0
        s = self.r.uniform(-.8, .8)
        casse = ((R2 * s, R2 * .72, 0), (s, .8, 0)) if self.r.random() < .4 and not couche else None
        k = self.forme((x, cy, z), R2 + 3, f, m, casse=casse)
        rm = (R1 + R2) / 2
        n = int(2 * np.pi * rm / (7.5 if t else 6))
        ax = A @ np.array([0, 0, 1])
        faces = ["+y"] if couche else ["+x", "-x"] if abs(ax[0]) > .7 else ["+z", "-z"]
        for face in faces:
            allume = self.r.random() < self.eveil(x, z)
            for i in range(n):
                p = A @ np.array([rm * np.cos(2 * np.pi * i / n), rm * np.sin(2 * np.pi * i / n), 0])
                b = PETITES[self.r.integers(len(PETITES))] if t else np.array([[1, 0, 1], [0, 1, 0], [1, 0, 1]], bool)
                if t == 2 and i % 2 == 0:
                    b = self.signe()
                if couche:
                    self.graver(k, b, face, x + p[0], z + p[2], allume, 3)
                else:
                    self.graver(k, b, face, (z + p[2]) if face[1] == "x" else (x + p[0]), cy + p[1], allume, 3)
        self.eclats(x, z, R2 * .8, m, 3)
        return R2 * (.95 if couche else .8)

    def sphere(self, x, z, t, m):
        R = [4.6, 7.6, 11.6][t]
        x, z, y = int(x), int(z), self.sol(x, z, R * .6)
        cy = y + int(R * self.r.uniform(.35, .65))
        G = rot(0, *self.r.uniform(-25, 25, 2))

        def f(P):
            r = np.linalg.norm(P, axis=-1)
            h = np.abs((P @ G)[..., 1])
            sillon = (np.abs(h - R * .62) < .55) & (r > R - 1.1)                # deux sillons parallèles
            return (r < R) & ~sillon, (np.abs(h - R * .62) < 1.6) & (r > R - 1.6)
        k = self.forme((x, cy, z), R + 1, f, m, erosion=.03, casse=((R * .5, R * .6, 0), (.6, .7, self.r.uniform(-.4, .4))) if self.r.random() < .35 else None)
        b = agrandir(self.signe(), 2) if t == 2 else self.signe() if t else PETITES[self.r.integers(len(PETITES))]
        for g in ("+x", "-x", "+z", "-z"):
            self.graver(k, b, g, z if g[1] == "x" else x, cy + (1 if t < 2 else 0), None, 4)
        self.eclats(x, z, R, m, 2)
        return R

    def pyramide(self, x, z, t, m, envers=False):
        L, H = [(13, 9), (21, 15), (31, 23)][t]
        x, z, y = int(x), int(z), self.sol(x, z, L * .3 if not envers else 2)
        s = -1 if envers else 1
        a = np.arctan2(H, L / 2)
        plans = [((i * np.sin(a), s * np.cos(a), 0), np.cos(a) * H if not envers else 0) for i in (1, -1)] + [((0, s * np.cos(a), i * np.sin(a)), np.cos(a) * H if not envers else 0) for i in (1, -1)]
        plans += [((0, -1, 0), 4)] if not envers else [((0, 1, 0), H)]
        R = rot(0, *(self.r.uniform(-5, 5, 2) if not envers else self.r.uniform(-9, 9, 2)))
        k = self.polyedre((x, y - (3 if envers else 0), z), (L, H + 6, L), plans, m, R, casse=((0, H * .82, 0), (.3, 1, -.2)) if not envers and self.r.random() < .5 else None)
        b = agrandir(self.signe(), 2) if t == 2 else self.signe()
        v = y + (b.shape[0] / 2 + 2.5 if not envers else H - 4 - b.shape[0] / 2)
        for f in ("+x", "-x", "+z", "-z"):
            self.graver(k, b, f, z if f[1] == "x" else x, v, None, 8)
        if envers:
            self.graver(k, cadre(L - 6, L - 6, self.signe()), "+y", x, z, None, 5)
        self.eclats(x, z, L * .5, m, 3)
        return L * (.55 if not envers else .4)

    def renversee(self, x, z, t, m):
        return self.pyramide(x, z, t, m, True)

    def cairn(self, x, z, t, m):
        a, n = [(3.6, 3), (5.2, 4), (7.2, 5)][t]
        x, z = int(x), int(z)
        y, r0 = self.sol(x, z, a) - 1, a * 1.3
        autres = [k for k in MATIERES if k != "calcite"]
        for i in range(n):
            droit = i % 2 == 0
            R = rot(0 if droit else self.r.uniform(25, 65), *(self.r.uniform(-5, 5, 2)))
            e = a * self.r.uniform(.72, .9)
            k = self.boite((x + self.r.uniform(-.8, .8), y + e, z + self.r.uniform(-.8, .8)), (a, e, a), m if droit else str(self.r.choice(autres)), R)
            if a >= 4.2:
                for f in ("+x", "-x", "+z", "-z"):
                    self.graver(k, self.signe() if e >= 4.2 else PETITES[self.r.integers(len(PETITES))], f, z if f[1] == "x" else x, y + e, None, 5)
            y += 2 * e - .4
            a *= self.r.uniform(.74, .86)
        self.eclats(x, z, r0, m, 3)
        return r0

    def orgues(self, x, z, t, m):
        r, n = [(2.6, 6), (3.3, 8), (4.1, 11)][t]
        x, z, k = int(x), int(z), None
        places = [(0, 0)] + [(np.cos(a) * r * 1.76, np.sin(a) * r * 1.76) for a in np.arange(6) * np.pi / 3] + [(np.cos(a) * r * 3.2, np.sin(a) * r * 3.2) for a in np.arange(6) * np.pi / 3 + .5]
        for i in sorted(self.r.choice(len(places), n, replace=False)):
            px, pz = x + places[i][0], z + places[i][1]
            if not self.haut[int(pz), int(px)]:
                continue
            y = self.sol(px, pz, 1)
            H = r * self.r.uniform(1.6, 5.2) * (1.35 - .05 * i)
            plans = [((np.cos(a), 0, np.sin(a)), r * .92) for a in np.arange(6) * np.pi / 3] + [((self.r.uniform(-.2, .2), 1, self.r.uniform(-.2, .2)), H), ((0, -1, 0), 5)]
            k = self.polyedre((round(px), y, round(pz)), (r + 2, H + 6, r + 2), plans, m, erosion=.02)
            if H > 9:
                b = np.concatenate([np.concatenate([PETITES[j], np.zeros((1, 3), bool)]) for j in self.r.integers(0, len(PETITES), int((H - 3) // 6))])
                for f in ("+x", "-x"):
                    self.graver(k, b, f, round(pz), y + H / 2 + .5, None, 2)
        return r * 4

    def triangle(self, x, z, t, m):
        H, E, ep = [(13, 2, 3.2), (21, 2.6, 4.4), (30, 3.1, 6.6)][t]
        x, z, y = int(x), int(z), self.sol(x, z, 4)
        A = rot(90 * self.r.integers(2), *self.r.uniform(-6, 6, 2))
        L = H * .62
        n = np.array([H, L]) / np.hypot(H, L)

        def f(P):
            q = P @ A
            bord = np.minimum(n[1] * H - (np.abs(q[..., 0]) * n[0] + q[..., 1] * n[1]), q[..., 1] + 5)
            e = np.sort(np.stack([bord, np.where(q[..., 1] < 1, 9, ep - bord), E - np.abs(q[..., 2])], -1), -1)
            return (e[..., 0] > 0) & ~((bord > ep) & (q[..., 1] < 1) & (np.abs(q[..., 0]) < L - ep * 1.3)), e[..., 1] < 1.0
        k = self.forme((x, y, z), (H, H + 6, H), f, m)
        ax = A @ np.array([0, 0, 1])
        for face in (["+x", "-x"] if abs(ax[0]) > .7 else ["+z", "-z"]):
            allume = self.r.random() < self.eveil(x, z)
            for cote in (1, -1):
                for v in np.arange(4, H - ep * 1.9, 7.5 if t else 6):
                    w = cote * (L * (1 - v / H) - ep * .5 / n[0])
                    p = A @ np.array([w, v, 0])
                    self.graver(k, PETITES[self.r.integers(len(PETITES))] if t < 2 else self.signe(), face, (z + p[2]) if face[1] == "x" else (x + p[0]), y + v, allume, 3)
        self.eclats(x, z, L * .9, m, 3)
        return L

    def trilithe(self, x, z, t, m, ecrit=None, axe=None):
        L, H, e = [(5, 9, 7), (7, 14, 9), (9, 20, 11)][t]                       # pilier, hauteur, linteau
        x, z, y = int(x), int(z), self.sol(x, z, 5)
        le_mot = ecrit or str(self.r.choice([w for w in MOTS if len(w) <= 5]))
        b = mot(le_mot) if t else np.concatenate([np.concatenate([PETITES[i], np.zeros((5, 1), bool)], 1) for i in self.r.integers(0, len(PETITES), 4)], 1)[:, :-1]
        demi = max(b.shape[1] / 2 + 3, L * 1.6)
        ax = self.r.integers(2) if axe is None else axe                         # 0 : on passe selon z, 1 : selon x
        R = rot(90 * ax)
        for s in (1, -1):
            p = R @ np.array([s * (demi - L / 2 - .5), 0, 0])
            k = self.boite((x + round(p[0]), y + H / 2 - 3, z + round(p[2])), (L / 2, H / 2 + 3, L / 2), m, R @ rot(0, *self.r.uniform(-2, 2, 2)))
            self.ecrire(k, x + round(p[0]), y + H / 2, z + round(p[2]), H - 3, L, ["+x", "-x", "+z", "-z"])
        k = self.boite((x, y + H + (e - 1) / 2, z), (demi, (e + 1.6) / 2, L / 2 + .6), m, R @ rot(0, 0, self.r.uniform(-2.5, 2.5) if ecrit is None else 0))
        for f in (["+z", "-z"] if ax == 0 else ["+x", "-x"]):
            self.graver(k, b, f, x if ax == 0 else z, y + H + (e - 1) / 2, True if ecrit else None, 2)
        return demi

    def octaedre(self, x, z, t, m, y=None):
        r, h = [(3.6, 6), (5.6, 10), (8.2, 15)][t]
        x, z, y = int(x), int(z), self.sol(x, z, r) if y is None else y
        n = [np.array([np.cos(a), r / h, np.sin(a)]) for a in (np.arange(4) * np.pi / 2 + np.pi / 4)]
        d = r * .74 / np.linalg.norm(n[0])
        plans = [(q, d * 1.) for q in n] + [(q * [1, -1, 1], d) for q in n]
        self.cylindre((x, y, z), r * 1.35, 1.6, m, y0=-4)
        cy = y + 3 + h * .78
        k = self.polyedre((x, round(cy), z), (r + 3, h + 3, r + 3), plans, m, rot(0, *self.r.uniform(-4, 4, 2)), erosion=0)
        b = self.signe() if t else PETITES[self.r.integers(len(PETITES))]
        for f in ("+x", "-x", "+z", "-z"):
            self.graver(k, agrandir(b, 2) if t == 3 else b, f, z if f[1] == "x" else x, round(cy), None, 5)
        for i in range(4 + t):                                                # petites pierres en suspension
            a = 2 * np.pi * i / (4 + t) + .4
            self.boite((x + np.cos(a) * (r + 3), cy + self.r.uniform(-h * .5, h * .4), z + np.sin(a) * (r + 3)), (.9 + .3 * t,) * 3, m, rot(*self.r.uniform(-45, 45, 3)), erosion=0)
        return r + 4

    def cylindre(self, c, r, h, m, y0=0, R=np.eye(3), **k):
        def f(P):
            q = P @ R
            e = np.sort(np.stack([r - np.hypot(q[..., 0], q[..., 2]), h - q[..., 1], q[..., 1] - y0], -1), -1)
            return e[..., 0] > 0, e[..., 1] < 1.0
        n = max(h, -y0) + r + 2
        return self.forme(c, n, f, m, **k)

    def colonne(self, x, z, t, m):
        r, H = [(2.6, 11), (3.6, 17), (4.6, 25)][t]
        x, z, y = int(x), int(z), self.sol(x, z, r)
        k = self.cylindre((x, y, z), r, H, m, y0=-5, casse=((0, H * .8, 0), (self.r.uniform(-.7, .7), 1, self.r.uniform(-.7, .7))))
        self.cylindre((x, y, z), r + 1.6, 2.4, m, y0=-5)
        self.ecrire(k, x, y + 3 + (H * .7 - 3) / 2, z, H * .7 - 4, 5 if t < 2 else 7, ["+x", "-x", "+z", "-z"], tolerance=3)
        a = self.r.uniform(0, 2 * np.pi)                                       # le haut est tombé à côté
        px, pz = x + np.cos(a) * (r * 2 + H * .3), z + np.sin(a) * (r * 2 + H * .3)
        if self.haut[int(np.clip(pz, 0, N - 1)), int(np.clip(px, 0, N - 1))]:
            self.cylindre((px, self.sol(px, pz, 2) + r * .6, pz), r, H * .24, m, y0=-H * .24, R=rot(np.degrees(-a) + 90, 88, self.r.uniform(-15, 15)))
        return r * 2 + H * .35

    def prisme(self, x, z, t, m):
        """Prisme à trois ou cinq côtés, planté de travers."""
        r, H, c = [(4, 11), (6, 19), (8.5, 30)][t] + (int(self.r.choice([3, 5])),)
        x, z, y = int(x), int(z), self.sol(x, z, r * .7)
        a0 = np.pi / 2 * self.r.integers(4)
        plans = [((np.cos(a0 + 2 * np.pi * i / c), 0, np.sin(a0 + 2 * np.pi * i / c)), r * (.62 if c == 3 else .85)) for i in range(c)] + [((.45, .9, .2), H * .85), ((0, -1, 0), 6)]
        R = rot(0, *self.r.uniform(-14, 14, 2))
        k = self.polyedre((x, y, z), (H * .5 + r, H + 7, H * .5 + r), plans, m, R)
        for f in ("+x", "-x", "+z", "-z"):
            dec = R @ np.array([0, H * .42, 0])
            b = mot("".join(self.r.choice(list(PLEINES), max(1, int(H * .6 // 9)))), True) if t else PETITES[self.r.integers(len(PETITES))]
            self.graver(k, b, f, round(z + dec[2]) if f[1] == "x" else round(x + dec[0]), y + H * .42, None, 5)
        self.eclats(x, z, r, m, 3)
        return r

    # -------------------------------------------------------- les trois lieux
    def allee(self):
        """Dix pylônes, deux par deux, de part et d’autre du chemin : COEUR à gauche, ROCHE à droite."""
        for i, zc in enumerate(range(82, 46, -8)):
            for s, lettre in ((-1, "COEUR"[i]), (1, "ROCHE"[i])):
                x, z = int(round(sentier(np.array(float(zc))) + C + s * 9)), zc + C
                y = self.sol(x, z, 2)
                H = 11 + i % 2 * 2
                k = self.boite((x, y + H / 2 - 2, z), (3.5, H / 2 + 2, 2.5), "ardoise" if i % 2 else "brique")
                for f in ("+z", "-z"):
                    self.graver(k, RUNES[lettre], f, x, y + H - 6, True, 1)
                self.graver(k, RUNES[lettre][1:6], "+x" if s < 0 else "-x", z, y + H - 6, True, 1)

    def cercle(self):
        """Le Cercle : douze menhirs dépareillés autour d'un grand signe gravé dans le sol."""
        zc = CLAIRIERES[0][0]
        x0, z0 = int(round(float(vallee(zc)))) + C, zc + C
        y = self.sol(x0, z0, 8)
        k = self.cylindre((x0, y, z0), 11.5, .6, "tuf", y0=-3, erosion=0)
        Z, X = np.meshgrid(np.arange(-11, 12), np.arange(-11, 12), indexing="ij")
        q = np.hypot(X, Z)
        b = (np.abs(q - 9.6) < .5) | (np.abs(q - 5.4) < .5)
        b[8:15, 9:14] |= RUNES["G"]
        self.graver(k, b, "+y", x0, z0, True, 3, creuse=False)
        for i in range(8):
            a = np.pi * i / 4 + np.pi / 8
            self.graver(k, np.ones((2, 2), bool) if i % 2 else np.array([[1, 0, 1], [0, 1, 0], [1, 0, 1]], bool), "+y", x0 + 7.5 * np.cos(a), z0 + 7.5 * np.sin(a), True, 3, creuse=False, dessus="amethyst_block")
        styles = ["brique", "andesite", "ardoise", "tuf"]
        for i in range(12):
            a = 2 * np.pi * (i + .5) / 12
            x, z = int(round(x0 + 20 * np.cos(a))), int(round(z0 + 20 * np.sin(a)))
            if abs(x - C - float(sentier(np.array(float(z - C))))) < 8:         # le chemin passe
                continue
            L, H = int(self.r.choice([5, 7])), int(self.r.integers(8, 17))
            yy = self.sol(x, z, 2)
            R = rot(0, *self.r.uniform(-7, 7, 2))
            plans = [((1, 0, 0), L / 2), ((-1, 0, 0), L / 2), ((0, 0, 1), L / 2), ((0, 0, -1), L / 2), ((self.r.uniform(-.5, .5), 1, self.r.uniform(-.5, .5)), H), ((0, -1, 0), 5)]
            k = self.polyedre((x, yy, z), (L + 4, H + 6, L + 4), plans, styles[i % 4], R)
            self.ecrire(k, x, yy + H * .45, z, H * .8, L, ["+x", "-x", "+z", "-z"], tolerance=3)

    def coeur(self):
        """Le Cœur : la Grande Pierre, un obélisque de près de soixante-dix blocs sur un socle à huit côtés."""
        x0, z0 = int(round(float(vallee(COEUR)))) + C, COEUR + C
        y = self.sol(x0, z0, 10)
        huit = lambda r, h, m: self.polyedre((x0, y, z0), r + 2, [((np.cos(a), 0, np.sin(a)), r) for a in np.arange(8) * np.pi / 4] + [((0, 1, 0), h), ((0, -1, 0), 4)], m, erosion=0)
        for r, h, m in ((21.5, 1.5, "tuf"), (18.5, 2.5, "ardoise"), (15.5, 3.5, "brique"), (9.5, 4.5, "ardoise")):
            k = huit(r, h, m)
            if r == 15.5:
                for i in range(16):
                    a = 2 * np.pi * i / 16
                    self.graver(k, PETITES[i % 12], "+y", x0 + 13 * np.cos(a), z0 + 13 * np.sin(a), True, 1, creuse=False)
            if r == 18.5:
                Z, X = np.meshgrid(np.arange(-18, 19), np.arange(-18, 19), indexing="ij")
                o = np.max([X * np.cos(a) + Z * np.sin(a) for a in np.arange(8) * np.pi / 4], 0)
                self.graver(k, np.abs(o - 16.9) < .5, "+y", x0, z0, True, 1, creuse=False, dessus="amethyst_block")
        Z, X = np.meshgrid(np.arange(-9, 10), np.arange(-9, 10), indexing="ij")
        rayons = (np.minimum(np.abs(X), np.abs(Z)) == 0) | (np.abs(np.abs(X) - np.abs(Z)) == 0)
        q = np.hypot(X, Z)
        self.graver(k, (rayons & (q > 3) & (q < 8.4)) | (np.abs(q - 2.6) < .6), "+y", x0, z0, True, 1, creuse=False)
        etat = self.r.bit_generator.state                                      # l'obélisque ne change rien au tirage des autres pierres
        self.grand_obelisque(x0, y + 4, z0)
        self.r.bit_generator.state = etat

    def grand_obelisque(self, x, y, z, L=17, H=72):
        """La Grande Pierre : SOUVIENS TOI en tournant autour, trois signes par face."""
        p, tete = np.arctan(L * .15 / H), H - L * .8
        plans = [((s * np.cos(p), np.sin(p), 0), L / 2) for s in (1, -1)] + [((0, np.sin(p), s * np.cos(p)), L / 2) for s in (1, -1)]
        plans += [((s * .8, .6, 0), .6 * tete + .8 * L * .36) for s in (1, -1)] + [((0, .6, s * .8), .6 * tete + .8 * L * .36) for s in (1, -1)] + [((0, -1, 0), 6)]
        k = self.polyedre((x, y, z), (L + 3, H + 6, L + 3), plans, "ardoise", erosion=0)
        S = (slice(int(y + tete) - 1, int(y + H) + 6), slice(z - L, z + L + 1), slice(x - L, x + L + 1))
        pointe = self.M[S] == k                                                # la pointe est claire, posée sur un anneau de lumière
        self.V[S][pointe] = self.b("calcite")
        anneau = pointe[0] & ~ni.binary_erosion(pointe[0])
        self.V[S][0][anneau] = self.b(ALLUMEE)
        self.fige[S] |= pointe
        for face, m in (("+z", "SOU"), ("+x", "VIE"), ("-z", "NST"), ("-x", "OI.")):
            self.graver(k, mot(m, True, e=2), face, z if face[1] == "x" else x, y + 5 + 25, True, 4)
        for v in (y + 3, int(y + tete) - 4):                                        # deux ceintures d'améthyste éteinte
            T = self.M[v] == k
            self.V[v][T & ~ni.binary_erosion(T) & ~self.fige[v]] = self.b("polished_blackstone")

    def atelier(self, x, z):
        """L'Atelier des Graveurs : une pyramide à trois étages adossée à la colline, avec une grande salle."""
        etat = self.r.bit_generator.state
        y = int(self.haut[z, x + 18]) + 1
        ks = []
        for demi, bas, haut_, m in ((15.5, -12, 10, "brique"), (11.5, 9, 20, "ardoise"), (7.5, 19, 28, "brique")):
            ks.append(self.boite((x, y + (bas + haut_) / 2 - .5, z), (demi, (haut_ - bas) / 2, demi), m, erosion=.05))
        for f in ("+x", "+z", "-z", "-x"):
            u = z if f[1] == "x" else x
            self.graver(ks[1], mot("NOM"), f, u, y + 14.5, True, 1)
            self.graver(ks[2], self.signe(), f, u, y + 23.5, True, 1)
            for d in (-10, 10):
                self.graver(ks[0], self.signe(), f, u + d, y + 5, None, 1)
        self.octaedre(x, z, 0, "calcite", y=y + 28)
        self.r.bit_generator.state = etat
        return y

    # -------------------------------------------------------- l'intérieur
    def creuser(self, x0, x1, y0, y1, z0, z1, mur="stone_bricks", sol="polished_deepslate", ouvert=False):
        """Vide un volume (bornes comprises) et habille ses parois."""
        B = (slice(y0 - 1, y1 + 2), slice(z0 - 1, z1 + 2), slice(x0 - 1, x1 + 2))
        V, F = self.V[B], self.fige[B]
        dur = (V > 0) & ~F
        V[1:-1][dur[1:-1]] = np.where(self.r.random(V.shape)[1:-1] < .8, self.b(mur), self.b("cracked_" + mur if mur == "stone_bricks" else mur))[dur[1:-1]]
        if not ouvert:                                                         # ouvert : la salle continue vers le bas
            V[0][V[0] >= 0] = self.b(sol)
        V[-1][dur[-1]] = self.b("deepslate_tiles")
        I = (slice(y0, y1 + 1), slice(z0, z1 + 1), slice(x0, x1 + 1))
        self.V[I], self.M[I] = 0, 0

    def lampe(self, *P):
        for x, y, z in P:
            self.V[y, z, x], self.fige[y, z, x] = self.b(ALLUMEE), True

    def salles(self, ya, atelier, pyramides):
        """Les chambres : la grande salle de l'Atelier et une chambre dans chaque grande pyramide. Toutes s'ouvrent vers l'est."""
        x, z = atelier
        self.creuser(x - 11, x + 11, ya, ya + 7, z - 11, z + 11)
        self.creuser(x - 7, x + 7, ya + 8, ya + 16, z - 7, z + 7, ouvert=True)              # le plafond monte au milieu
        self.creuser(x + 12, x + 18, ya, ya + 5, z - 2, z + 2)
        for a in (-1, 1):
            for b in (-1, 1):                                                  # quatre piliers, une rune allumée au milieu
                px, pz = x + 7 * a, z + 7 * b
                self.V[ya:ya + 8, pz - 1:pz + 2, px - 1:px + 2] = self.b("deepslate_bricks")
                self.lampe(*[(px + i * a * -2 + a, ya + 3, pz) for i in (0, 1)], *[(px, ya + 3, pz + i * b * -2 + b) for i in (0, 1)])
                self.lampe((x + 11 * a, ya + 7, z + 11 * b), (x + 4 * a, ya + 17, z + 4 * b), (x + 8 * a, ya + 12, z), (x, ya + 12, z + 8 * b), (x + 12 * a, ya + 3, z + 7 * b), (x + 7 * a, ya + 3, z + 12 * b))
                self.V[ya + 8:ya + 17, pz, px] = self.b("deepslate_bricks")
                self.ebauche(x - 2 + 5 * b if a < 0 else x + 2 + 5 * b, ya, z + 9 * a, a)
        Z, X = np.meshgrid(np.arange(-3, 4), np.arange(-2, 3), indexing="ij")
        for i, j in np.argwhere(RUNES["N"]):
            self.lampe((x - 2 + j, ya - 1, z - 3 + i))
        for px, pz, demi, haut_, larg in pyramides:
            px, pz = int(px), int(pz)
            y = int(self.haut[pz, min(N - 1, px + int(demi * 1.0) + 2)]) + 1
            c = 5 if demi > 12 else 3
            self.creuser(px - c, px + c, y, y + (6 if demi > 12 else 4), pz - c, pz + c)
            self.creuser(px + c + 1, px + int(demi) + 3, y, y + 3, pz - larg, pz + larg)
            for a in (-1, 1):
                for b in (-1, 1):
                    self.lampe((px + c * a, y + (6 if demi > 12 else 4), pz + c * b))
            self.chambres.append((px, y, pz, c))

    def ebauche(self, x, y, z, a):
        """Un golem jamais fini : un socle, deux jambes, un torse, et pas encore de visage."""
        P, G = self.b("polished_andesite"), self.b("andesite")
        self.V[y, z - 1:z + 2, x - 1:x + 2] = self.b("smooth_stone")
        self.V[y + 1:y + 3, z, x - 1], self.V[y + 1:y + 3, z, x + 1] = G, G
        self.V[y + 3:y + 5, z, x - 1:x + 2] = P
        self.V[y + 5, z, x] = G


def fabriquer(g):
    noms = ["air", "dirt", "stone"] + SOL + [b for b in DESSOUS if b != "stone"]
    V = np.zeros((NY, N, N), np.uint16)
    m, d, haut, bas, X, Z, ecart, large = relief(g)
    chemin = peindre(V, noms, m, d, haut, bas, X, Z, g)
    r = np.random.default_rng(g + 100)
    dedans = np.abs(ecart) - large                                            # négatif dans le fond de la vallée

    # --- plan de pose : les grandes d'abord. Géantes sur les versants, petites partout
    TAILLE = {"obelisque": (5, 7, 9), "stele": (5, 8, 10), "cube": (5, 8, 12), "anneau": (7, 11, 16), "sphere": (5, 8, 12), "pyramide": (7, 12, 17), "renversee": (5, 8, 11), "cairn": (5, 7, 10), "orgues": (9, 12, 15),
              "triangle": (8, 13, 18), "trilithe": (9, 16, 19), "octaedre": (7, 10, 13), "colonne": (8, 12, 16), "prisme": (4, 6, 9)}
    file = [(k, t) for k, n in NOMBRES.items() for t in range(3) for _ in range(n[t])]
    file.sort(key=lambda t: (-t[1], -TAILLE[t[0]][t[1]]))
    interdit = [(vallee(np.array(float(z))) + C, z + C, q) for z, q in ((CLAIRIERES[0][0], 27), (COEUR, 30), (DEPART, 34), (108, 14), (76, 17), (58, 17), (PORTE, 25))]
    poses = []
    for genre, t in file:
        q, mieux = TAILLE[genre][t], None
        for _ in range(500):
            x, z = r.uniform(10, N - 10, 2)
            i, j = int(z), int(x)
            if t and abs(x - C) < q + 13:                                         # la vue du départ jusqu'au Cœur reste ouverte
                continue
            if d[i, j] < q + 5 or chemin[i, j] < q * .8 + 5 or (t == 2 and dedans[i, j] < 8) or any(np.hypot(x - a, z - b) < q + c for a, b, c in interdit):
                continue
            e = min([np.hypot(x - a, z - b) - q - c for a, b, c, *_ in poses] or [99])
            if e < 10:
                continue
            pente = np.ptp(haut[max(0, i - 4):i + 5, max(0, j - 4):j + 5])
            vu = -abs(dedans[i, j] - (34 if t == 2 else 18 if t else 12)) / (45 if t else 70)      # assez près de la vallée pour être vues
            note = min(e, 34) / 24 + vu - pente * .06 + r.uniform(0, .35)
            if mieux is None or note > mieux[0]:
                mieux = (note, x, z)
        if mieux:
            poses.append((mieux[1], mieux[2], q, genre, t))
    occupe = np.min([np.hypot(X + C - a, Z + C - b) - c for a, b, c, *_ in poses] + [np.hypot(X + C - a, Z + C - b) - c for a, b, c in interdit], 0)
    rochers(V, noms, haut, d, chemin, occupe, g)

    eveil = lambda x, z: .45 + .5 * np.clip((C + 40 - z) / 180, 0, 1)         # plus on s'approche du Cœur, plus les runes sont éveillées
    ch = Vallee(V, noms, haut, g + 200, eveil)
    ch.coeur()
    ch.cercle()
    ch.allee()
    ch.trilithe(float(sentier(np.array(float(PORTE)))) + C, PORTE + C, 2, "ardoise", "GOLEM", 0)
    matieres, compte = ["brique", "andesite", "ardoise", "tuf", "basalte"], {}
    for x, z, q, genre, t in poses:
        mat = "basalte" if genre == "orgues" else "calcite" if genre in ("octaedre", "sphere") and r.random() < .35 else str(r.choice(matieres[:4]))
        rayon = getattr(ch, genre)(x, z, t, mat)
        ch.socle(x, z, rayon * .8)
        compte[genre] = compte.get(genre, 0) + 1
    ya = ch.atelier(*ATELIER)
    ch.mousse()
    ch.salles(ya, ATELIER, [(x, z, (15.5 if t == 2 else 10.5), 0, (2 if t == 2 else 1)) for x, z, q, genre, t in poses if genre == "pyramide" and t])
    ch.atelier_y = ya

    l, _ = ni.label(V > 0)                                                    # miettes laissées en l'air par l'usure (les pierres suspendues sont plus grosses)
    taille = np.bincount(l.ravel())
    V[(taille[l] < 5) & (V > 0)] = 0
    enterre = (V[1:] > 0) & (V[:-1] == noms.index("grass_block")) & (V[1:] != noms.index("moss_carpet") if "moss_carpet" in noms else True)
    V[:-1][enterre] = noms.index("dirt")
    return V, noms, m, haut, poses, compte, ch


def plan(V, noms, chemin):
    clef = lambda n: COULEURS[n.split("[")[0]]
    K = np.array([clef(n) for n in noms], float)
    dessus = V.shape[0] - 1 - np.argmax((V > 0)[::-1], 0)
    vide = ~(V > 0).any(0)
    im = K[np.take_along_axis(V, dessus[None], 0)[0]]
    im *= np.clip(1 + .09 * (np.roll(dessus, 1, 0) * -1. + dessus), .55, 1.4)[..., None]
    im[vide] = COULEURS["air"]
    Image.fromarray(np.clip(np.concatenate([im, K[V[::-1, C - 5]]]), 0, 255).astype(np.uint8)).resize((N * 3, (N + V.shape[0]) * 3), Image.NEAREST).save(chemin)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--graine", type=int, default=15)
    p.add_argument("--sans-monde", action="store_true", help="seulement les images et terrain.npz, pour régler")
    a = p.parse_args()
    V, noms, m, haut, poses, compte, ch = fabriquer(a.graine)
    plan(V, noms, ICI / "images/plan.png")
    np.savez_compressed(ICI.parent / "terrain-golems.npz", volume=V, noms=np.array(noms), terre=m, haut=haut, coin=np.array([-C, 0, -C]), formes=ch.M, chambres=np.array(ch.chambres), atelier=np.array([ATELIER[0], ch.atelier_y, ATELIER[1]]))
    x, z = int(round(float(sentier(np.array(float(DEPART)))))), DEPART
    y = int(haut[z + C, x + C]) + 1
    fiche = json.loads((ICI / "ile.json").read_text("utf8"))
    fiche["depart"] = {"x": x, "y": y, "z": z, "yaw": 180}
    (ICI / "ile.json").write_text(json.dumps(fiche, ensure_ascii=False, indent=2) + "\n", "utf8")
    print(compte, sum(compte.values()), "structures au hasard ; départ", x, y, z, "; hauteur max", int(np.nonzero((V > 0).any((1, 2)))[0].max()), "; blocs", int((V > 0).sum()))
    if not a.sans_monde:
        ecrire_monde(V, noms, ICI.parent / "Portalrush-pierrame/monde", ICI / "monde", fiche["nom"], (x, y, z, 180), (-C, 0, -C))
