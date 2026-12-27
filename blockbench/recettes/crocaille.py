"""Crocaille : une bête de rocaille, tête en coin de carrière, dos hérissé de petits menhirs, deux blocs tenus par une lueur."""
from golems import SORTIE, dessin, golem, lueur, signe

M = golem("crocaille", 21)
M.quadrupede(dos=14, avant=-6, arriere=8, ecart=5, cou=(0, 15, -9), tete=(0, 15, -13), queue=(0, 15, 12))

# deux gros blocs séparés : on voit la lueur entre les épaules et la croupe
M.cube("chest", "epaules", (-7, 9, -11), (14, 11, 9), "granit", dessus=("mousse", 2))
M.cube("chest", "garrot", (-5, 19, -10), (10, 3, 7), "granit", dessus=("mousse", 2), tourne=(-7, 0, 0))
M.cube("chest", "poitrail", (-5, 7, -12.4), (10, 8, 3), "ardoise")
M.cube("hips", "croupe", (-5, 9.5, 4.5), (10, 9, 9), "granit", dessus=("mousse", 1))
M.cube("hips", "rein", (-3.5, 8.5, 3.4), (7, 7, 2), "ardoise")
lueur(M, "fx_coeur", (0, 13.5, 1), "body")
M.cube("fx_coeur", "coeur", (-3, 10.5, -3), (6, 6, 8), "rune")

# petits menhirs plantés dans le dos
for i, (g, x, y, z, h, l, a, b) in enumerate((("chest", 0, 20, -8, 9, 3, 24, 0), ("chest", -4, 19.6, -5.4, 6, 3, 30, 14), ("chest", 4, 19.6, -5.4, 7, 3, 30, -14), ("hips", 0, 17.2, 6, 7, 3, 38, 0), ("hips", -3, 17, 9, 4, 2, 44, 16), ("hips", 3, 17, 9, 5, 2, 44, -16))):
    M.cube(g, f"menhir_{i}", (x - l / 2, y, z - 1), (l, h, 2), "ardoise", tourne=(a, 0, b), pivot=(x, y, z))

# tête : un coin de pierre, arcade lourde, dents de calcite
M.cube("neck", "cou", (-3.5, 11, -13), (7, 7, 5), "ardoise")
M.cube("head", "crane", (-5, 12.6, -21), (10, 8, 9), "granit", dessus=("mousse", 1))
M.cube("head", "arcade", (-5.5, 18, -22.2), (11, 3, 6), "ardoise", tourne=(7, 0, 0))
M.cube("head", "museau", (-3.5, 12.8, -25), (7, 4, 5), "granit", motifs=dessin(["cc...cc", ".......", "......."], {"c": ("creux", 0)}))
M.cube("head", "orbites", (-4.5, 15.6, -21.3), (9, 3, 1), "creux")
M.paire("head", "corne", (4.4, 18.4, -17), (3, 5, 3), "ardoise", tourne=(38, 0, -20), pivot=(5.5, 19, -15.5))
lueur(M, "fx_yeux", (0, 17, -21.6), "head")
M.paire("fx_yeux", "oeil", (1.6, 16.2, -21.75), (2, 2, 1), "rune")
M.os("jaw", (0, 13, -14.5), "head")
M.cube("jaw", "machoire", (-4, 9.8, -24), (8, 3, 10), "ardoise")
for x in (2.1, -.5, -3.1):
    M.cube("jaw", f"dent_bas_{x}", (x, 12.2, -23.9), (1, 2, 1), "calcite")
for x in (.8, -1.8):
    M.cube("head", f"dent_haut_{x}", (x, 11.4, -24.8), (1, 2, 1), "calcite")
M.paire("head", "croc", (2.6, 10.8, -24.85), (1, 3, 1), "calcite")

# une rune sur chaque épaule
lueur(M, "fx_rune_right", (7, 14, -6.5), "chest")
lueur(M, "fx_rune_left", (-7, 14, -6.5), "chest")
signe(M, "fx_rune_right", "L", (7, 14, -6.5), "east")
signe(M, "fx_rune_left", "H", (-7, 14, -6.5), "west")

# queue : deux cailloux
M.cube("tail", "caillou_1", (-1.5, 12.5, 13), (3, 3, 4), "ardoise")
M.os("tail_2", (0, 14, 17.5), "tail")
M.cube("tail_2", "caillou_2", (-1, 12.8, 17.8), (2, 2, 4), "granit")
M.souple("tail", (0, 14, 18), raideur=70, amorti=6, bornes=(-30, 40))
M.souple("tail_2", (0, 13.8, 22), raideur=50, amorti=5, bornes=(-30, 40))

# pattes : cuisse claire, jambe sombre, gros pied carré
M.membre("leg_front", 5, 6, "granit", haut=1)
M.membre("foreleg", 4, 4, "ardoise", haut=.5, bas=.5)
M.membre("leg_back", 5, 7, "granit", haut=1)
M.membre("shin", 4, 5, "ardoise", haut=.5, bas=.5)
M.membre("hock", 3, 3, "ardoise", haut=.5, bas=.5)
M.pied("paw_front", 6, 6, "granit", hauteur=3, talon=3, dessus=("mousse", 1))
M.pied("paw_back", 5, 6, "granit", hauteur=3, talon=3)

M.animer_quadrupede(lourdeur=.75, pas=4)
M.morsure("bite", .95)
M.coup_de_tete("gore", 1.15)
M.bond()
M.enregistrer(SORTIE / "crocaille.bbmodel")
