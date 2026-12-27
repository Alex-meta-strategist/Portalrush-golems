"""Les six armes de la vallée, taillées dans les mêmes pierres que ses golems.

    PYTHONPATH=<skill>/scripts python armes.py ../armes
"""
import sys
from pathlib import Path

import dessiner_armes as D
from dessiner_armes import Arme, motif

SORTIE = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent / "armes")
SORTIE.mkdir(parents=True, exist_ok=True)
D.MATIERES.update({k: D.T(*v) for k, v in {
    "granit": ((80, 80, 83), (98, 98, 101), (117, 117, 119), (137, 137, 139), (157, 157, 158)), "ardoise": ((33, 34, 40), (45, 46, 53), (58, 59, 67), (73, 74, 83), (91, 92, 102)),
    "tuf": ((68, 77, 71), (86, 95, 88), (104, 113, 104), (124, 132, 121), (145, 150, 139)), "calcite": ((176, 176, 172), (198, 198, 193), (216, 216, 211), (232, 232, 227)),
    "rune": ((222, 160, 208), (240, 196, 228), (250, 226, 242), (255, 247, 253)), "mousse": ((34, 48, 22), (50, 70, 30), (70, 94, 40), (94, 120, 52), (124, 148, 70))}.items()})
rune = dict(lumiere=15)

# ---- Griffe de Crocaille : trois crocs de pierre sur une poignée de cuir
A = Arme("griffe_crocaille", graine=3)
A.groupe("poignee")
A.centre("pommeau", 8, -6, -3.5, 3, 3, "granit")
A.centre("poignee", 8, -3.5, 4, 2, 2, "cuir")
A.centre("lien", 8, .5, 1.5, 2.4, 2.4, "mousse")
A.groupe("garde")
A.cube("bloc", (4, 4, 6), (12, 7.5, 10), "granit", sens="x")
A.cube("mousse", (3.8, 6.6, 5.8), (9, 7.8, 10.2), "mousse", sens="x")
A.cube("fente", (6, 5, 5.7), (10, 6, 10.3), "rune", **rune)
A.groupe("lame")
for i, (x, z, l) in enumerate(((5.2, 8, 0), (8, 8, 2.4), (10.8, 8, .6))):
    p = A.segment(f"croc_{i}_a", (x, 7), 0, 5 + l, 2.4, 2.2, "ardoise", z=z)
    p = A.segment(f"croc_{i}_b", (p[0], p[1] - .4), 22.5, 4.4, 2, 1.8, "granit", z=z)
    p = A.segment(f"croc_{i}_c", (p[0], p[1] - .5), 45, 3.6, 1.3, 1.3, "calcite", z=z)
A.enregistrer(SORTIE / "griffe_crocaille.bbmodel", poignee=.25, echelle=.6, angle=-14)

# ---- Pique-Menhir : une longue hampe, une pierre levée au bout
A = Arme("pique_menhir", graine=5)
A.groupe("hampe")
A.centre("talon", 8, -16, -13, 3, 3, "granit")
A.centre("hampe_bas", 8, -13, 2, 2, 2, "bois_noir")
A.centre("prise", 8, -2, 4, 2.4, 2.4, "cuir")
A.centre("hampe_haut", 8, 4, 16, 2, 2, "bois_noir")
A.groupe("pointe")
A.centre("collier", 8, 14, 17.5, 4.5, 4.5, "ardoise")
A.centre("anneau", 8, 17, 18, 5.2, 5.2, "rune", **rune)
A.centre("menhir", 8, 18, 26, 4, 3, "tuf", motif=[motif(["....", "1.1.", ".1..", "1.1.", ".1.."], "rune")])
A.centre("menhir_haut", 8, 25.5, 29.5, 2.8, 2.2, "tuf")
A.centre("dard", 8, 29, 32, 1.4, 1.2, "calcite")
A.segment("eclat_a", (6.4, 18.5), 45, 4, 1.6, 1.6, "ardoise")
A.segment("eclat_b", (9.6, 18.5), -45, 4, 1.6, 1.6, "ardoise")
A.enregistrer(SORTIE / "pique_menhir.bbmodel", poignee=1, echelle=.5, angle=-12)

# ---- Poing de Cognegrès : un poing arraché, monté sur un manche
A = Arme("poing_cognegres", graine=7)
A.groupe("manche")
A.centre("pommeau", 8, -9, -6.5, 3, 3, "ardoise")
A.centre("manche", 8, -6.5, 12, 2.2, 2.2, "bois_noir")
A.centre("prise", 8, -3.5, 3.5, 2.6, 2.6, "cuir")
A.groupe("poing")
A.cube("poignet", (4.5, 11, 4.5), (11.5, 14, 11.5), "ardoise")
A.cube("paume", (2.5, 14, 3), (13.5, 23, 13), "granit")
for i in range(4):
    A.cube(f"doigt_{i}", (.8, 14.6 + i * 2.1, 3.4), (3.4, 16.5 + i * 2.1, 12.6), "ardoise", sens="z")
A.cube("pouce", (4, 17, 1.6), (9, 20, 4), "ardoise", sens="x")
A.cube("mousse", (7, 22, 2.8), (13.8, 23.6, 13.2), "mousse", sens="x")
for a, b, c, d in ((7, 15.5, 11.5, 16.4), (7, 21, 11.5, 21.9), (8.8, 16.4, 9.7, 21)):
    A.cube(f"rune_{b}", (a, b, 12.8), (c, d, 13.4), "rune", **rune)
    A.cube(f"rune_dos_{b}", (a, b, 2.6), (c, d, 3.2), "rune", **rune)
A.enregistrer(SORTIE / "poing_cognegres.bbmodel", poignee=.2, echelle=.46, angle=-12)

# ---- Bâton Murmurant : un petit visage de pierre et ses éclats
A = Arme("baton_murmurant", graine=9)
A.groupe("baton")
A.centre("bout", 8, -14, -11, 2.4, 2.4, "ardoise")
A.centre("baton_bas", 8, -11, 2, 1.8, 1.8, "tuf")
A.centre("prise", 8, -2, 4, 2.3, 2.3, "cuir")
A.centre("baton_haut", 8, 4, 15, 1.8, 1.8, "tuf")
A.groupe("visage")
A.centre("socle", 8, 14, 16, 5, 4, "ardoise")
A.centre("lueur", 8, 16, 17, 3.4, 2.6, "rune", **rune)
A.centre("stele", 8, 17, 24, 6, 3.4, "tuf", motif=[motif(["......", "00..00", "03..30", "..11..", "......", ".0000."], "ardoise", ("north", "south"))])
A.cube("oeil_a", (5.6, 21.1, 6), (7.2, 22, 10), "rune", **rune)
A.cube("oeil_b", (8.8, 21.1, 6), (10.4, 22, 10), "rune", **rune)
A.cube("pointe", (6, 22, 6.6), (10, 26, 9.4), "tuf", tourne=("z", 45), pivot=(8, 24, 8))
A.centre("mousse", 8, 23.4, 24.4, 6.4, 3.8, "mousse")
for i, (x, y) in enumerate(((2.8, 18), (13.2, 19.5), (3.6, 24.5), (12.4, 26))):
    A.cube(f"eclat_{i}", (x - .8, y, 7.2), (x + .8, y + 3, 8.8), "calcite", tourne=("z", 22.5 * (-1) ** i))
A.enregistrer(SORTIE / "baton_murmurant.bbmodel", poignee=1, echelle=.52, angle=-12)

# ---- Lame Gravée : une stèle affûtée, un nom sur toute la longueur
A = Arme("lame_gravee", graine=12)
A.groupe("poignee")
A.centre("pommeau", 8, -8, -5, 3.4, 3.4, "calcite")
A.centre("pommeau_rune", 8, -5.4, -4.8, 3.8, 3.8, "rune", **rune)
A.centre("poignee", 8, -5, 3.5, 2.2, 2, "cuir")
A.groupe("garde")
A.cube("garde", (2, 3.5, 6), (14, 6, 10), "calcite", sens="x")
A.segment("corne_a", (3, 5), 45, 4, 2.2, 2.4, "ardoise")
A.segment("corne_b", (13, 5), -45, 4, 2.2, 2.4, "ardoise")
A.groupe("lame")
A.centre("coeur", 8, 6, 26, 3, 2.4, "ardoise")
A.cube("fil_a", (5, 6, 7.3), (6.6, 24, 8.7), "calcite")
A.cube("fil_b", (9.4, 6, 7.3), (11, 24, 8.7), "calcite")
A.cube("pointe", (6, 23.4, 7.2), (10, 27.4, 8.8), "calcite", tourne=("z", 45), pivot=(8, 25.4, 8))
A.centre("pointe_bout", 8, 27, 30, 1.6, 1.2, "calcite")
for i, (x0, y0, x1, y1) in enumerate(((7.6, 8, 8.4, 12), (7, 12, 9, 12.8), (7, 14, 7.8, 17), (8.2, 14, 9, 17), (7, 18.4, 9, 19.2), (7.6, 19.2, 8.4, 22.6))):
    A.cube(f"rune_{i}", (x0, y0, 6.6), (x1, y1, 9.4), "rune", **rune)
A.enregistrer(SORTIE / "lame_gravee.bbmodel", poignee=-.5, echelle=.56, angle=-14)

# ---- Marteau du Gravéternel : le bout de l'obélisque
A = Arme("marteau_graveternel", graine=15)
A.groupe("manche")
A.centre("talon", 8, -14, -10.5, 4, 4, "calcite")
A.centre("manche", 8, -10.5, 17, 2.6, 2.6, "ardoise")
A.centre("prise_bas", 8, -7, -1, 3, 3, "cuir")
A.centre("prise_haut", 8, 3, 8, 3, 3, "cuir")
A.centre("bague", 8, 15.4, 17, 4.4, 4.4, "rune", **rune)
A.groupe("tete")
A.cube("bloc", (1, 17, 3), (15, 27, 13), "tuf")
A.cube("bande", (6, 16.6, 2.6), (10, 27.4, 13.4), "ardoise")
A.cube("face", (-1.5, 18.5, 4.5), (1, 25.5, 11.5), "calcite")
A.cube("dos", (15, 18, 4), (17.4, 26, 12), "ardoise")
A.cube("mousse", (.8, 26.4, 2.8), (6.4, 27.6, 13.2), "mousse", sens="x")
for z0, z1 in ((2.4, 2.9), (13.1, 13.6)):
    for i, (x0, y0, x1, y1) in enumerate(((2, 24.6, 5.4, 25.4), (2, 18.8, 5.4, 19.6), (2.4, 19.6, 3.2, 24.6), (4.2, 19.6, 5, 24.6), (11, 24.6, 14, 25.4), (12.1, 18.8, 12.9, 24.6))):
        A.cube(f"rune_{i}_{z0}", (x0, y0, z0), (x1, y1, z1), "rune", **rune)
A.enregistrer(SORTIE / "marteau_graveternel.bbmodel", poignee=0, echelle=.42, angle=-12)
