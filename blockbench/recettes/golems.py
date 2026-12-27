"""Ce que tous les golems de l'île ont en commun : les pierres, la lumière des runes, les signes gravés.

Lance une recette avec les scripts du skill portalrush-ile dans PYTHONPATH :
    PYTHONPATH=<skill>/scripts python crocaille.py ../monstres
"""
import math
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "terrain"))
from dessiner_monstres import Monstre, dessin  # noqa: F401
from runes import RUNES

SORTIE = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent / "monstres")


def golem(id, graine):
    M = Monstre(id, graine=graine)
    M.matiere("granit", [(80, 80, 83), (98, 98, 101), (117, 117, 119), (137, 137, 139), (157, 157, 158)], "roche")
    M.matiere("ardoise", [(33, 34, 40), (45, 46, 53), (58, 59, 67), (73, 74, 83), (91, 92, 102)], "roche")
    M.matiere("tuf", [(68, 77, 71), (86, 95, 88), (104, 113, 104), (124, 132, 121), (145, 150, 139)], "roche")
    M.matiere("calcite", [(176, 176, 172), (198, 198, 193), (216, 216, 211), (232, 232, 227)], "roche")
    M.matiere("rune", [(222, 160, 208), (240, 196, 228), (250, 226, 242), (255, 247, 253)], "lueur")
    M.matiere("creux", [(20, 18, 26), (29, 26, 37), (40, 36, 50)], "uni")
    M.lueurs = []
    depart = M.animation

    def animation(nom, duree, f, boucle=False, tenir=False):
        """Les runes respirent doucement, s'avivent pendant une attaque et s'éteignent à la mort."""
        def g(t):
            u, q = t / duree, dict(f(t))
            for i, n in enumerate(M.lueurs):
                if nom == "death":
                    e = max(0., 1 - max(0., u - .3) / .5) * (1 if u < .3 or int(u * 40) % 3 else .7)
                elif nom in ("idle", "walk", "run"):
                    e = 1 + .05 * math.sin(2 * math.pi * (u + i * .21))
                else:
                    e = 1 + .16 * math.sin(math.pi * min(1, u * 1.6)) ** 2
                q.setdefault(n + "*", e)
            return q
        depart(nom, duree, g, boucle, tenir)
    M.animation = animation
    return M


def lueur(M, nom, pivot, parent, **k):
    """Un groupe qui brille dans le noir. Son nom commence par fx_."""
    M.os(nom, pivot, parent, **k)
    M.lueurs.append(nom)


def signe(M, groupe, lettre, centre, face="north", e=1, saillie=.35):
    """Pose une rune de l'île en relief lumineux : e = taille d'un point. centre = milieu du signe, sur la face."""
    b, fait = RUNES[lettre].copy(), 0
    H, L = b.shape
    while b.any():                                                             # recouvre le signe avec le moins de barres possible
        mieux = None
        for i in range(H):
            for j in range(L):
                for h, l in [(n, 1) for n in range(1, H - i + 1)] + [(1, n) for n in range(1, L - j + 1)]:
                    if b[i:i + h, j:j + l].all() and (mieux is None or h * l > mieux[0]):
                        mieux = (h * l, i, j, h, l)
        _, i, j, h, l = mieux
        b[i:i + h, j:j + l] = False
        u, v = (j - L / 2) * e, (H / 2 - i - h) * e
        x, y, z = centre
        if face == "north":                                                    # vu de devant, la droite du spectateur est du côté des x négatifs
            coin, t = (x - u - l * e, y + v, z - saillie), (l * e, h * e, 1)
        elif face == "south":
            coin, t = (x + u, y + v, z + saillie - 1), (l * e, h * e, 1)
        elif face == "east":                                                   # x positif
            coin, t = (x + saillie - 1, y + v, z - u - l * e), (1, h * e, l * e)
        else:
            coin, t = (x - saillie, y + v, z + u), (1, h * e, l * e)
        M.cube(groupe, f"{groupe}_{lettre.lower()}{fait}", coin, t, "rune")
        fait += 1
