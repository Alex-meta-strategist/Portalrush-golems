"""Murmuroche : une stèle qui flotte. Un visage gravé, deux mains sans bras, des éclats qui tombent sans jamais toucher le sol."""
import math

from golems import SORTIE, dessin, golem, lueur, signe

M = golem("murmuroche", 55)
M.flottant(centre=24, epaules=34, ecart_epaules=12, tete=38)

# le corps : une stèle en deux morceaux, fendue par la lumière
M.cube("torso", "stele", (-6, 24, -3), (12, 14, 6), "tuf", dessus=("mousse", 1))
M.cube("torso", "bordure_bas", (-7, 22.6, -3.6), (14, 3, 7), "ardoise")
M.paire("torso", "montant", (5.3, 24.2, -3.45), (2, 13, 7), "ardoise", gonfle=.05)
lueur(M, "fx_phrase", (0, 30.5, -3.4), "torso")
signe(M, "fx_phrase", "S", (0, 31.2, -3.2), "north")
lueur(M, "fx_dos", (0, 30.5, 3.4), "torso")
signe(M, "fx_dos", "M", (0, 31, 3.2), "south")
lueur(M, "fx_fente", (0, 39, 0), "torso")
M.cube("fx_fente", "fente", (-4, 37.6, -2), (8, 3, 4), "rune")

# la tête : le haut de la stèle, taillé en pointe, avec un visage calme
M.cube("head", "front", (-6, 40, -4), (12, 10, 7), "tuf", dessus=("mousse", 2))
M.cube("head", "pointe", (-4.2, 46, -3.4), (8, 8, 6), "tuf", tourne=(0, 0, 45), pivot=(-.2, 50, 0))
M.cube("head", "arcade", (-6.5, 46, -4.8), (13, 2, 3), "ardoise")
M.cube("head", "nez", (-1, 42, -5.2), (2, 5, 2), "tuf")
M.paire("head", "orbite", (1.4, 43.4, -4.3), (4, 3, 1), "creux")
M.cube("head", "bouche", (-2.5, 40.8, -4.3), (5, 1, 1), "creux")
M.paire("head", "oreille", (5.6, 41, -2.5), (2, 6, 4), "ardoise")
lueur(M, "fx_yeux", (0, 44.6, -4.6), "head")
M.paire("fx_yeux", "oeil", (2.4, 44, -4.75), (2, 1, 1), "rune")

# trois éclats dessous, de plus en plus petits, qui traînent
for i, (p, y, t, m) in enumerate((("body", 21.4, (8, 5, 5), "tuf"), ("eclat_1", 15, (6, 4, 4), "ardoise"), ("eclat_2", 9.6, (3, 4, 3), "tuf"))):
    M.os(f"eclat_{i + 1}", (0, y, 0), p)
    M.cube(f"eclat_{i + 1}", f"eclat_{i + 1}", (-t[0] / 2, y - t[1], -t[2] / 2), t, m)
for i, (p, y, l) in enumerate((("body", 21, 5), ("eclat_1", 14.6, 3), ("eclat_2", 9, 2))):     # une goutte de lumière à chaque joint
    lueur(M, f"fx_lien_{i}", (0, y + 1, 0), p)
    M.cube(f"fx_lien_{i}", f"lien_{i}", (-l / 2, y, -l / 2), (l, 2, l), "rune")
for i, y in ((1, 15), (2, 9.6), (3, 4)):
    M.souple(f"eclat_{i}", (0, y, 0), raideur=55 - 8 * i, amorti=5, bornes=(-30, 40))

# mains : trois doigts, pas de bras
M.paire("main", "paume", (9.4, 16.5, -3), (5, 5, 5), "ardoise")
for i, (x, z) in enumerate(((9.2, -3), (11.6, -3.4), (13.4, -1))):
    M.paire("main", f"doigt_{i}", (x, 12.4, z), (2, 4, 2), "tuf")
M.paire("arm", "epauliere", (9.6, 31.6, -3), (6, 5, 6), "ardoise", dessus=("mousse", 2), tourne=(0, 0, -10))

# la couronne : quatre petites pierres levées qui tournent lentement autour de la tête
M.os("couronne", (0, 45, 0), "torso")
for i in range(4):
    a = math.pi / 2 * i + math.pi / 4
    M.cube("couronne", f"pierre_{i}", (13 * math.cos(a) - 1, 42.5, 13 * math.sin(a) - 1), (2, 6, 2), "calcite", tourne=(0, -math.degrees(a), 8))
# l'éclat qu'elle lance : caché, sauf pendant l'incantation
M.os("fx_trait", (-12, 13, -4), "main_left")
M.cube("fx_trait", "trait", (-13.5, 11.5, -8), (3, 3, 8), "rune", tourne=(0, 0, 45))
M.cube("fx_trait", "trait_pierre", (-13.5, 11.5, -3), (3, 3, 4), "calcite")

# le pilier qu'elle fait jaillir du sol : jamais visible sur elle, il sert de modèle au pouvoir
M.os("pilier_sol", (0, 0, 0), "root")
M.cube("pilier_sol", "fut", (-5, -6, -5), (10, 32, 10), "tuf", dessus=("ardoise", 3))
M.cube("pilier_sol", "pointe", (-3.5, 25, -3.5), (7, 7, 7), "ardoise", tourne=(0, 45, 0))
M.cube("pilier_sol", "bague", (-5.5, 18, -5.5), (11, 2, 11), "calcite")
for f, c in (("north", (0, 9, -5)), ("south", (0, 9, 5)), ("east", (5, 9, 0)), ("west", (-5, 9, 0))):
    signe(M, "pilier_sol", {"north": "J", "south": "U", "east": "R", "west": "P"}[f], c, f)

vieux = M.animation


def animation(nom, duree, f, boucle=False, tenir=False):
    def g(t):
        u, q = t / duree, dict(f(t))
        q["couronne"] = (0, 34 * math.sin(2 * math.pi * u) if boucle else 0, 0)
        q["couronne@"] = (0, .8 * math.sin(2 * math.pi * u + 1) if boucle else 0, 0)
        q["pilier_sol*"] = 0
        q["fx_trait*"] = min(1, max(0, (u - .12) / .3)) if nom == "cast" and u < .6 else 0
        if nom == "death":
            q["couronne*"] = max(0, 1 - 2 * u)
        if nom == "cast":
            q["couronne"] = (0, 200 * u, 0) if u < .5 else (0, 100 + 80 * (u - .5) * 2, 0)
        return q
    vieux(nom, duree, g, boucle, tenir)


M.animation = animation
M.animer_flottant(lourdeur=.6, penche=11)
M.par_cles("death", 1.9, [                                                      # la lumière lâche, la stèle tombe d'un bloc à plat ventre
    (0, {}), (.35, {"body@": (0, 3, 2), "body": (-16, 0, 5), "head": (-14, 10, 0), "arm_right": (-50, 0, 40), "arm_left": (-50, 0, -40)}),
    (.95, {"body@": (0, -18.6, -3), "body": (80, 0, 6), "head": (-4, 0, 0), "arm_right": (-20, 0, 70), "arm_left": (-20, 0, -78), "eclat_1": (-70, 0, 0)}),
    (1.1, {"body@": (0, -17.4, -3), "body": (74, 0, 5), "head": (-10, 0, 0), "arm_right": (-12, 0, 70), "arm_left": (-12, 0, -78), "eclat_1": (-66, 0, 0)}),
    (1.3, {"body@": (0, -19, -3), "body": (82, 0, 5), "head": (0, 0, 0), "arm_right": (-16, 0, 74), "arm_left": (-16, 0, -80), "eclat_1": (-74, 0, 0)}),
    (1.9, {"body@": (0, -19, -3), "body": (82, 0, 5), "head": (0, 0, 0), "arm_right": (-16, 0, 74), "arm_left": (-16, 0, -80), "eclat_1": (-74, 0, 0)})], tenir=True)
M.incantation("cast", 1.6)
M.ecrasement("pilier", 1.9)
M.frappe_large("souffle", 1.2)
M.enregistrer(SORTIE / "murmuroche.bbmodel")
