"""Cognegrès : un ouvrier de pierre taillée. Torse en trapèze, tête enfoncée, poings plus gros que la tête, une rune par poing."""
from golems import SORTIE, dessin, golem, lueur, signe

M = golem("cognegres", 34)
M.bipede(hanches=12, epaules=29, ecart_epaules=12, ecart_jambes=4.5, coude=20, main=11, tete=30, taille=14)

# bassin étroit, torse très large, joint de lumière entre les deux
M.cube("body", "bassin", (-6, 10, -4), (12, 5, 8), "ardoise")
M.cube("body", "plaque", (-3, 8, -4.7), (6, 6, 1), "granit")
lueur(M, "fx_ceinture", (0, 16, 0), "torso")
M.cube("fx_ceinture", "ceinture", (-5, 14.6, -3.5), (10, 3, 7), "rune")
M.cube("torso", "ventre", (-6.5, 17, -4.5), (13, 5, 9), "ardoise")
M.cube("torso", "poitrine", (-9.5, 21, -6), (19, 10, 12), "granit", dessus=("mousse", 2))
M.cube("torso", "linteau", (-11, 28.5, -5), (22, 4, 10), "granit", dessus=("mousse", 1), tourne=(3, 0, 0))
M.cube("torso", "fente", (-4, 22, -6.4), (8, 8, 1), "creux")
lueur(M, "fx_poitrine", (0, 26, -6.6), "torso")
signe(M, "fx_poitrine", "J", (0, 26, -6.4), "north")

# dos : une stèle cassée, encore plantée
M.cube("torso", "stele", (-4.5, 22, 5.4), (9, 16, 3), "tuf", tourne=(-9, 0, 5), pivot=(0, 24, 6))
M.cube("torso", "stele_eclat", (.5, 37.4, 4.4), (4, 3, 3), "tuf", tourne=(-9, 0, 24), pivot=(1, 38, 5))
lueur(M, "fx_stele", (0, 30, 9), "torso", rot=(-9, 0, 5))
signe(M, "fx_stele", "B", (0, 30.6, 8.2), "south")

# tête basse, sans cou, un heaume carré
M.cube("head", "crane", (-4, 28.5, -8.5), (8, 8, 8), "granit")
M.cube("head", "visiere", (-4.5, 34, -9.4), (9, 3, 9), "ardoise", tourne=(5, 0, 0))
M.cube("head", "regard", (-3.5, 31.6, -8.9), (7, 3, 1), "creux")
M.cube("head", "menton", (-3, 27.4, -9.2), (6, 3, 3), "ardoise")
lueur(M, "fx_yeux", (0, 33, -9.2), "head")
M.paire("fx_yeux", "oeil", (1, 32.2, -9.4), (2, 1, 1), "rune")

# épaules en blocs, bras courts, avant-bras énormes
M.paire("arm", "epaule", (8.6, 24.4, -5), (9, 9, 10), "granit", dessus=("mousse", 3), tourne=(0, 0, -6))
M.paire("arm", "coin", (12.6, 32, -3), (4, 3, 6), "ardoise", tourne=(0, 0, -14))
M.membre("arm", 5, 5, "ardoise", haut=-3, bas=0)
M.membre("forearm", 9, 9, "granit", haut=1, bas=1.5)
M.membre("forearm", 10, 10, "ardoise", haut=1.6, longueur=1, nom="bague")
M.membre("main", 8, 8, "ardoise", haut=-1.6, longueur=7.4, nom="poing", dessus=("granit", 2))
for s, x, l, f in (("_right", 16.5, "G", "east"), ("_left", -16.5, "L", "west")):
    lueur(M, "fx_poing" + s, (x, 15.5, 0), "forearm" + s)
    signe(M, "fx_poing" + s, l, (x, 15.5, 0), f)

# jambes courtes, pieds larges
M.membre("leg", 6, 7, "granit", haut=1)
M.membre("shin", 7, 7, "ardoise", haut=.5, bas=.5)
M.pied("foot", 8, 10, "granit", hauteur=3, talon=4)

M.garde.update(torso=(9, 0, 0), head=(-6, 0, 0), arm_right=(-10, 0, 10), arm_left=(-6, 0, -12), forearm_right=(-24, 0, 0), forearm_left=(-20, 0, 0))
M.animer_bipede(lourdeur=.9, penche=8, pas=3.8)
M.frappe_haute("punch", 1.3)
M.frappe_large("swing", 1.4, main="left")
M.ecrasement("slam", 1.8)
M.enregistrer(SORTIE / "cognegres.bbmodel")
