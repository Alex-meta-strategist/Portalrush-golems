"""Gravéternel : le chef. Un géant fait de monuments : linteau pour épaules, stèle pour visage, obélisque brisé pour marteau."""
from golems import SORTIE, dessin, golem, lueur, signe

M = golem("graveternel", 89)
M.bipede(hanches=22, epaules=48, ecart_epaules=19, ecart_jambes=8, coude=33, main=18, tete=50, taille=26)

# le torse : trois assises séparées par des joints de lumière
M.cube("body", "bassin", (-10, 18, -7), (20, 9, 14), "ardoise")
M.cube("body", "tablier", (-6, 10, -8), (12, 14, 2), "granit", dessous=("ardoise", 3))
lueur(M, "fx_tablier", (0, 17, -8.4), "body")
signe(M, "fx_tablier", "N", (0, 17.2, -8), "north")
lueur(M, "fx_joint_bas", (0, 28, 0), "torso")
M.cube("fx_joint_bas", "joint_bas", (-8.5, 26.4, -5.5), (17, 4, 11), "rune")
M.cube("torso", "ventre", (-11, 29, -7.5), (22, 7, 15), "granit")
lueur(M, "fx_joint_haut", (0, 36.5, 0), "torso")
M.cube("fx_joint_haut", "joint_haut", (-9.5, 35, -6.5), (19, 3, 13), "rune")
M.cube("torso", "poitrine", (-15, 37, -9.5), (30, 14, 19), "granit", dessus=("mousse", 2))
M.cube("torso", "linteau", (-19, 48.6, -7.5), (38, 7, 15), "ardoise", dessus=("mousse", 3))
M.cube("torso", "cadre", (-7, 37.6, -10.2), (14, 12, 1), "creux")
lueur(M, "fx_poitrine", (0, 43.6, -10.4), "torso")
signe(M, "fx_poitrine", "G", (0, 43.6, -10), "north")
M.paire("torso", "pilier", (7.4, 37.2, -10.8), (4, 13, 2), "ardoise", gonfle=.06)

# dans le dos, un morceau de temple : trois stèles en éventail
for i, (x, h, a, m) in enumerate(((0, 30, 0, "tuf"), (-9, 23, 14, "ardoise"), (9, 25, -13, "ardoise"))):
    M.cube("torso", f"monument_{i}", (x - 4.5, 44, 9 + (i > 0) * 1.4), (9, h, 4), m, tourne=(-10, 0, a), pivot=(x * .5, 46, 10), dessus=("mousse", 3))
lueur(M, "fx_monument", (0, 62, 13), "torso", rot=(-10, 0, 0))
signe(M, "fx_monument", "U", (0, 64, 15.6), "south")

# la tête : une stèle à visage, couronnée de pierres levées
M.cube("head", "crane", (-6, 49, -13), (12, 14, 10), "granit")
M.cube("head", "heaume", (-7, 59.6, -14), (14, 4, 12), "ardoise", tourne=(4, 0, 0))
M.cube("head", "joues", (-6.6, 47.6, -12.4), (13, 6, 8), "ardoise")
M.cube("head", "barbe", (-4, 40.6, -14), (8, 9, 4), "tuf", dessous=("mousse", 3), tourne=(-6, 0, 0))
M.cube("head", "regard", (-5, 55.4, -13.5), (10, 3, 1), "creux")
M.cube("head", "nez", (-1, 52.6, -14.6), (2, 7, 2), "granit")
for i, (x, h, a) in enumerate(((-6, 5, 12), (-2.6, 8, 4), (1.4, 9, -3), (5, 6, -12))):
    M.cube("head", f"couronne_{i}", (x - 1, 63, -11), (3, h, 3), "calcite", tourne=(-6, 0, a), pivot=(x, 63, -9.5))
lueur(M, "fx_yeux", (0, 57, -13.8), "head")
M.paire("fx_yeux", "oeil", (1.6, 56, -14.1), (3, 2, 1), "rune")
lueur(M, "fx_barbe", (0, 45, -14.4), "head", rot=(-6, 0, 0))
signe(M, "fx_barbe", "E", (0, 46, -14.2), "north")

# bras : blocs empilés
M.paire("arm", "epaule", (13.6, 41, -8), (14, 14, 16), "granit", dessus=("mousse", 4), tourne=(0, 0, -5))
M.paire("arm", "borne", (20, 53.6, -4), (5, 7, 5), "ardoise", tourne=(0, 0, -16))
M.membre("arm", 8, 8, "ardoise", haut=-5, bas=0)
M.membre("forearm", 13, 13, "granit", haut=1.5, bas=1)
M.membre("forearm", 14, 14, "ardoise", haut=2.4, longueur=1, nom="bague")
M.membre("main", 11, 11, "ardoise", haut=-1.4, longueur=9, nom="poing")
for s, x, l, f in (("_right", 25.5, "R", "east"), ("_left", -25.5, "I", "west")):
    lueur(M, "fx_bras" + s, (x, 26, 0), "forearm" + s)
    signe(M, "fx_bras" + s, l, (x, 25.4, 0), f)

# le marteau : le bout d'un obélisque, tenu par la cassure
M.os("obelisque", (19, 12.5, 0), "main_right")
M.cube("obelisque", "manche", (17, 10.5, -16), (4, 4, 28), "ardoise")
M.cube("obelisque", "talon", (16.4, 9.9, 10), (5, 5, 4), "calcite")
M.cube("obelisque", "bloc", (11.5, 5, -34), (15, 15, 20), "tuf", dessus=("mousse", 2))
M.cube("obelisque", "bande", (11, 4.5, -19), (16, 16, 4), "ardoise")
M.cube("obelisque", "bout", (13.5, 7, -38), (11, 11, 5), "calcite")
lueur(M, "fx_marteau_right", (26.6, 12.5, -26), "obelisque")
signe(M, "fx_marteau_right", "J", (26.5, 12.5, -27), "east")
lueur(M, "fx_marteau_left", (11.4, 12.5, -26), "obelisque")
signe(M, "fx_marteau_left", "J", (11.5, 12.5, -27), "west")

# jambes : deux piliers
M.membre("leg", 11, 11, "granit", haut=1)
M.membre("shin", 13, 13, "ardoise", haut=.5, bas=1)
M.pied("foot", 14, 18, "granit", hauteur=5, talon=8, dessus=("mousse", 1))

M.garde.update(torso=(8, 0, 0), head=(-6, 0, 0), arm_right=(-14, 0, 8), arm_left=(-6, 0, -10), forearm_right=(-46, 0, 0), forearm_left=(-18, 0, 0))
M.tient("obelisque", repos=24)
M.animer_bipede(lourdeur=1, penche=6, pas=3.6, course=False)
M.frappe_haute("cleave", 1.7)
M.frappe_large("sweep", 1.9)
g, deux = M.taille, lambda x, f, w: {"arm_right": (x, 0, -10), "arm_left": (x, 0, 16), "forearm_right": (f, 0, 0), "forearm_left": (f, 0, 0), "obelisque": (w, 0, 0)}
M._attaque("seisme", 2.4, [                                                     # le marteau s'abat à plat, bien visible
    (0, {}), (.16, {"body@": (0, -2 * g, .6 * g), "torso": M._g("torso", 12), "head": M._g("head", -8), **deux(-30, -60, 20)}),
    (.42, {"body@": (0, .9 * g, 1.6 * g), "torso": M._g("torso", -24), "head": M._g("head", 6), **deux(-168, -34, 0), "pied_right": (0, 0, 0, 12), "pied_left": (0, 0, 0, 12)}),
    (.5, {"body@": (0, 1 * g, 1.8 * g), "torso": M._g("torso", -27), "head": M._g("head", 8), **deux(-172, -40, -4), "pied_right": (0, 0, 0, 14), "pied_left": (0, 0, 0, 14)}),
    (.6, {"body@": (0, -3.4 * g, -2.4 * g), "torso": M._g("torso", 30), "head": M._g("head", -20), **deux(-100, -14, 100), "pied_right": (.4, 0, -1.5 * g, 0), "pied_left": (-.4, 0, 1 * g, 10)}, lambda u: u ** 3),
    (.76, {"body@": (0, -3.6 * g, -2.4 * g), "torso": M._g("torso", 32), "head": M._g("head", -22), **deux(-98, -16, 100), "pied_right": (.4, 0, -1.5 * g, 0), "pied_left": (-.4, 0, 1 * g, 10)}), (1, {})], .58)
M.incantation("eveil", 2.2)
M.incantation("piliers", 2.2)
M.enregistrer(SORTIE / "graveternel.bbmodel")
