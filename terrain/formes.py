"""Des formes géométriques en pierre, au bloc près, et des runes gravées dedans.

Tout se passe dans un volume [y, z, x]. Une forme est une fonction qui dit, pour chaque bloc, s'il est dedans et s'il est
sur une arête. Une gravure est projetée le long d'un axe : elle creuse un bloc et pose la rune au fond, donc un signe
reste net même sur une face penchée.
"""
import numpy as np
from scipy import ndimage as ni

from runes import PETITES, RUNES, agrandir, cadre, mot

# matière : (blocs du corps du plus au moins fréquent, version moussue, arêtes, rune éteinte)
MATIERES = {
    "brique": (["stone_bricks", "stone_bricks", "cracked_stone_bricks", "stone_bricks", "andesite"], "mossy_stone_bricks", "polished_andesite", "deepslate_tiles"),
    "andesite": (["polished_andesite", "polished_andesite", "andesite", "stone"], "mossy_cobblestone", "smooth_stone", "deepslate_tiles"),
    "ardoise": (["polished_deepslate", "deepslate_bricks", "polished_deepslate", "cracked_deepslate_bricks", "cobbled_deepslate"], "mossy_cobblestone", "chiseled_deepslate", "amethyst_block"),
    "tuf": (["polished_tuff", "tuff_bricks", "polished_tuff", "tuff"], "mossy_cobblestone", "chiseled_tuff_bricks", "polished_blackstone"),
    "basalte": (["smooth_basalt", "polished_basalt[axis=y]", "smooth_basalt", "deepslate"], "mossy_cobblestone", "polished_blackstone", "amethyst_block"),
    "calcite": (["calcite", "calcite", "polished_diorite", "diorite"], "mossy_cobblestone", "smooth_stone", "deepslate_tiles"),
}
ALLUMEE = "pearlescent_froglight"


au_bloc = lambda v: int(np.floor(v + .5 + 1e-6))        # round() de Python saute une ligne sur deux quand on tombe sur une moitié


def rot(lacet=0, tangage=0, roulis=0):
    a, b, c = np.radians([lacet, tangage, roulis])
    Y = np.array([[np.cos(a), 0, np.sin(a)], [0, 1, 0], [-np.sin(a), 0, np.cos(a)]])
    X = np.array([[1, 0, 0], [0, np.cos(b), -np.sin(b)], [0, np.sin(b), np.cos(b)]])
    Z = np.array([[np.cos(c), -np.sin(c), 0], [np.sin(c), np.cos(c), 0], [0, 0, 1]])
    return Y @ X @ Z


class Chantier:
    def __init__(self, V, noms, haut, graine, eveil):
        self.V, self.noms, self.haut, self.eveil = V, noms, haut, eveil      # eveil(x, z) : chance qu'une rune soit allumée
        self.M = np.zeros(V.shape, np.uint16)                                # numéro de la forme à laquelle appartient chaque bloc
        self.fige = np.zeros(V.shape, bool)                                  # runes et vides de gravure : plus personne n'y touche
        self.r, self.n, self.style, self.centre = np.random.default_rng(graine), 0, {}, {}
        self.grain = np.random.default_rng(graine + 1).standard_normal((40, 60, 60))

    def b(self, nom):
        if nom not in self.noms:
            self.noms.append(nom)
        return self.noms.index(nom)

    def bruit(self, y, z, x, e):
        c = [np.mod(q / e, s - 1) for q, s in zip((y, z, x), self.grain.shape)]
        return ni.map_coordinates(self.grain, c, order=1, mode="wrap") / .6

    # ---------------------------------------------------------------- poser
    def forme(self, c, rayon, f, matiere, erosion=.06, casse=None, numero=None, sol_seul=False):
        """f(points centrés [..., 3] en x, y, z) -> (dedans, arête). Renvoie le numéro de la forme."""
        cx, cy, cz = c
        rx, ry, rz = (rayon,) * 3 if np.isscalar(rayon) else rayon
        N = self.V.shape
        x0, x1 = max(0, int(cx - rx)), min(N[2], int(cx + rx) + 2)
        y0, y1 = max(0, int(cy - ry)), min(N[0], int(cy + ry) + 2)
        z0, z1 = max(0, int(cz - rz)), min(N[1], int(cz + rz) + 2)
        y, z, x = np.meshgrid(np.arange(y0, y1), np.arange(z0, z1), np.arange(x0, x1), indexing="ij")
        P = np.stack([x - cx, y - cy, z - cz], -1).astype(float)
        dedans, arete = f(P)
        n = self.bruit(y, z, x, 2.3)
        if casse is not None:                                                 # un éclat manquant : demi-espace au bord irrégulier
            (px, py, pz), (nx, ny, nz) = casse
            dedans &= (P[..., 0] - px) * nx + (P[..., 1] - py) * ny + (P[..., 2] - pz) * nz + n * .7 < 0
        if erosion:
            dedans &= ~(arete & (n > np.quantile(n, 1 - erosion * 2.2)) & (self.r.random(n.shape) < .75))
        if numero is None:
            self.n += 1
            numero = self.n
        self.style[numero] = matiere
        self.centre.setdefault(numero, (cx, cz))
        corps, _, bord, _ = MATIERES[matiere]
        q = self.bruit(y, z, x, 3.4) + self.r.normal(0, .35, n.shape)
        rang = np.clip(((q + 1.9) / 3.8 * len(corps)).astype(int), 0, len(corps) - 1)
        rang = np.where(rang == len(corps) // 2, 0, rang)
        ids = np.array([self.b(k) for k in corps])[rang]
        ids = np.where(arete, self.b(bord), ids)
        S = (slice(y0, y1), slice(z0, z1), slice(x0, x1))
        ecrit = dedans & ~self.fige[S]
        self.V[S][ecrit] = ids[ecrit]
        self.M[S][ecrit] = numero
        return numero

    def boite(self, c, demi, matiere, R=np.eye(3), **k):
        a = np.array(demi, float)

        def f(P):
            d = np.sort(a - np.abs(P @ R), -1)
            return d[..., 0] > 0, d[..., 1] < 1.05
        return self.forme(c, list(np.abs(R) @ a + 1), f, matiere, **k)

    def polyedre(self, c, rayon, plans, matiere, R=np.eye(3), **k):
        """plans : [(normale, distance)]"""
        n = np.array([p[0] for p in plans], float)
        n /= np.linalg.norm(n, axis=1)[:, None]
        d = np.array([p[1] for p in plans], float)

        def f(P):
            e = np.sort(d - (P @ R) @ n.T, -1)
            return e[..., 0] > 0, e[..., 1] < 1.0
        return self.forme(c, rayon, f, matiere, **k)

    # ---------------------------------------------------------------- graver
    def graver(self, numero, b, face, u, v, eveil=None, tolerance=2, creuse=True, dessus=None):
        """Grave l'image b sur la forme. face : +x, -x, +z, -z ou +y. (u, v) = centre : (z ou x, hauteur), ou (x, z) pour +y."""
        s, axe = 1 if face[0] == "+" else -1, face[1]
        H, L = b.shape
        allume = self.r.random() < self.eveil(*self.centre[numero]) if eveil is None else eveil
        rune = self.b(dessus or (ALLUMEE if allume else MATIERES[self.style[numero]][3]))
        sens = {"+x": -1, "-x": 1, "+z": 1, "-z": -1, "+y": 1}[face]           # pour que le texte ne soit jamais à l'envers
        T = []
        A = {"x": 2, "z": 1, "y": 0}[axe]
        for i, j in np.argwhere(b):
            a = au_bloc(u + sens * (j - (L - 1) / 2))
            h = au_bloc(v + (H - 1) / 2 - i) if axe != "y" else au_bloc(v - (H - 1) / 2 + i)
            try:
                ligne = {"x": lambda: self.M[h, a, :], "z": lambda: self.M[h, :, a], "y": lambda: self.M[:, h, a]}[axe]()
            except IndexError:
                continue
            if h < 0 or a < 0:
                continue
            w = np.flatnonzero(ligne == numero)
            if len(w) < 2:
                continue
            T.append((h, a, w[-1] if s > 0 else w[0]))
        if not T:
            return 0
        m, faits = np.median([t[2] for t in T]), 0
        for h, a, p in T:
            if abs(p - m) > tolerance:
                continue
            ou = lambda k: {"x": (h, a, k), "z": (h, k, a), "y": (k, h, a)}[axe]
            devant, fond = ou(p + s), ou(p - s)
            if self.V[devant] and not self.M[devant] and creuse:             # enterré
                continue
            if not creuse:
                self.V[ou(p)], self.fige[ou(p)] = rune, True
            elif self.M[fond] == numero and not self.fige[ou(p)] and not self.fige[fond]:
                self.V[ou(p)], self.M[ou(p)], self.fige[ou(p)] = 0, 0, True
                self.V[fond], self.fige[fond] = rune, True
            faits += 1
        return faits

    # ---------------------------------------------------------------- vieillir
    def mousse(self, force=1.):
        V, M = self.V, self.M
        y, z, x = np.nonzero((M > 0) & ~ni.binary_dilation(self.fige, iterations=1))         # les runes restent lisibles
        n = self.bruit(y, z, x, 5.) + self.r.normal(0, .25, len(y))
        libre = V[np.minimum(y + 1, V.shape[0] - 1), z, x] == 0
        bas = y - self.haut[z, x]
        moussu = np.zeros(max(self.style) + 1, int)
        for k, s in self.style.items():
            moussu[k] = self.b(MATIERES[s][1])
        prend = (n * force > 1.25) | (libre & (n > .55)) | ((bas < 3) & (n + (3 - bas) * .35 > .75))
        V[y[prend], z[prend], x[prend]] = moussu[M[y[prend], z[prend], x[prend]]]
        vert = libre & (n > 1.0)
        V[y[vert], z[vert], x[vert]] = self.b("moss_block")
        tapis = libre & (n > .75) & ~vert & (self.r.random(len(n)) < .6) & ~self.fige[np.minimum(y + 1, V.shape[0] - 1), z, x]
        V[y[tapis] + 1, z[tapis], x[tapis]] = self.b("moss_carpet")

    def socle(self, x, z, rayon):
        """Le sol s'use autour d'une pierre : cailloux, mousse, gravier."""
        N = self.V.shape[1]
        Z, X = np.meshgrid(np.arange(max(0, int(z - rayon - 5)), min(N, int(z + rayon + 6))), np.arange(max(0, int(x - rayon - 5)), min(N, int(x + rayon + 6))), indexing="ij")
        d = np.hypot(X - x, Z - z) - rayon + self.bruit(np.zeros(X.shape), Z, X, 3.) * 1.7
        h = self.haut[Z, X]
        for seuil, nom in ((3.6, "moss_block"), (2.2, "mossy_cobblestone"), (.9, "cobblestone")):
            k = (d < seuil) & (h > 0) & (self.M[h, Z, X] == 0) & (self.r.random(d.shape) < .82)
            self.V[h[k], Z[k], X[k]] = self.b(nom)
