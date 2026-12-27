"""Rouleroc : un petit golem rond. Il replie bras et jambes, roule jusqu'à sa proie, puis se déplie pour frapper."""
from golems import SORTIE, dessin, golem, signe
from dessiner_monstres import arret, cos, doux, droit, elan, sin

M = golem("rouleroc", 34)
C, R = 12, 10                                                                  # hauteur du centre debout, rayon de la boule

# squelette à part : tout ce qui roule tourne autour du centre de la boule
M.genre, M.baisse, M.taille = "boule", 0, 1
M._au_dessus_du_sol = lambda v, g: None                                        # pas de bras à relever pendant qu'il roule
M.os("root", (0, 0, 0))
M.os("body", (0, C, 0), "root")
M.os("boule", (0, C, 0), "body")
M.os("fx_runes", (0, C, 0), "boule")
for c, suf in ((1, "_right"), (-1, "_left")):
    M.os("arm" + suf, (9.5 * c, C + 1.5, -.5), "body")
    M.os("foot" + suf, (4.5 * c, 3, 0), "root")


def bloc(nom, l, h, p, matiere, **k):
    """Un bloc centré sur la boule."""
    M.cube("boule", nom, (-l / 2, C - h / 2, -p / 2), (l, h, p), matiere, **k)


# la boule : trois plaques claires, trois sombres en retrait, un cœur
VISAGE = dessin(["..........", "..........", ".nnnn.nnnn", ".nnnn.nnnn", ".nnnn.nnnn", ".nnnn.nnnn", "..........", "..n.n.n.n.", "...n.n.n..", ".........."], {"n": ("creux", 0)})
bloc("plaque_avant", 10, 10, 20, "granit", motifs=VISAGE)
bloc("plaque_dessus", 10, 20, 10, "granit", gonfle=.05, dessus=("mousse", 2))
bloc("plaque_cote", 20, 10, 10, "granit", gonfle=.1)
bloc("arete_cote", 16, 16, 8, "ardoise", dessus=("mousse", 2))
bloc("arete_avant", 8, 16, 16, "ardoise", gonfle=.05, dessus=("mousse", 2))
bloc("arete_tour", 16, 8, 16, "ardoise", gonfle=.1)
bloc("coeur", 13, 13, 13, "tuf", dessus=("mousse", 1))
for i, (x, y, z, m) in enumerate(((1, 1, 1, "mousse"), (1, 1, -1, "granit"), (1, -1, 1, "granit"), (1, -1, -1, "tuf"), (-1, 1, 1, "tuf"), (-1, 1, -1, "mousse"), (-1, -1, 1, "ardoise"), (-1, -1, -1, "granit"))):
    M.cube("boule", f"caillou_{i}", (x * 5.1 - 2, C + y * 5.1 - 2, z * 5.1 - 2), (4, 4, 4), m, tourne=(9 * y, 11 * x, 7 * z))
M.cube("boule", "arcade", (-5.5, C + 2.7, -11), (11, 2, 3), "ardoise", dessus=("mousse", 1))
M.cube("boule", "menton", (-3, C - 5.6, -10.6), (6, 2, 3), "ardoise")

# yeux devant, et ROC gravé sur les trois autres côtés : ça tourne avec la boule
for x in (1.4, -3.4):
    M.cube("fx_runes", f"oeil_{x}", (x, C - .6, -10.45), (2, 3, 1), "rune")
signe(M, "fx_runes", "R", (R, C, 0), "east")
signe(M, "fx_runes", "O", (0, C, R), "south")
signe(M, "fx_runes", "C", (-R, C, 0), "west")

# bras courts et poings carrés, pieds plats
M.paire("arm", "epaule", (9.2, 9.6, -3), (4, 6, 5), "ardoise", dessus=("mousse", 1))
M.paire("arm", "poing", (8.9, 4.2, -4.2), (5, 6, 6), "granit")
M.paire("arm", "phalange", (9.4, 4.7, -5), (4, 3, 2), "tuf")
M.paire("foot", "pied", (1.8, 0, -6), (5, 3, 9), "granit", dessus=("mousse", 1))
M.paire("foot", "cheville", (2.6, 2.6, -2.4), (4, 3, 5), "ardoise")

# ------------------------------------------------------------------ animations
BAS = -1.7                                                                     # la boule descend toucher le sol quand les pieds rentrent
RENTRE = {"arm_right*": 0, "arm_left*": 0, "foot_right*": 0, "foot_left*": 0, "arm_right@": (-5, 0, 0), "arm_left@": (5, 0, 0), "foot_right@": (-1, 5, 0), "foot_left@": (1, 5, 0)}
bras = lambda x, z=0, x2=None: {"arm_right": (x, 0, z), "arm_left": (x if x2 is None else x2, 0, -z)}

d = 2.4
M.animation("idle", d, lambda t: {"body@": (0, .35 * sin(2 * t / d), 0), "boule": (2 * sin(2 * t / d + .2), 9 * sin(t / d), 3 * sin(t / d + .25)), "fx_runes*": 1.012 + .012 * sin(2 * t / d),
                                  "arm_right": (5 * sin(2 * t / d + .3), 0, 6 + 2 * sin(2 * t / d)), "arm_left": (5 * sin(2 * t / d + .4), 0, -6 - 2 * sin(2 * t / d))}, boucle=True)


def roule(D, saut):
    """Un tour complet : 4 blocs parcourus. Quatre petits heurts par tour, comme un caillou pas tout à fait rond."""
    return lambda t: {**RENTRE, "boule": (360 * t / D, 0, 0), "body@": (.4 * sin(t / D), BAS + saut * (1 - cos(4 * t / D)) / 2, 0), "body": (0, 0, 4 * sin(t / D)), "fx_runes*": 1.02}


M.animation("walk", 1.2, roule(1.2, .5), boucle=True)
M.animation("run", .8, roule(.8, .9), boucle=True)

# coup de boule : il se cambre, puis bascule en avant de tout son poids
M._attaque("coup_de_boule", 1.0, [
    (0, {}), (.3, {"boule": (-42, 0, 0), "body@": (0, -.6, 3.4), **bras(38, 16), "fx_runes*": 1.05}, arret), (.38, {"boule": (-46, 0, 0), "body@": (0, -.8, 3.8), **bras(42, 18), "fx_runes*": 1.08}),
    (.5, {"boule": (64, 0, 0), "body@": (0, 1.2, -7.5), **bras(62, 10), "fx_runes*": 1.1}, elan), (.6, {"boule": (52, 0, 0), "body@": (0, -.8, -6.5), **bras(30, 14)}, arret), (.78, {"boule": (18, 0, 0), "body@": (0, 0, -3), **bras(6, 8)}), (1, {})], .5)
# les deux poings
M._attaque("tape", 1.1, [
    (0, {}), (.32, {"boule": (-20, 0, 0), "body@": (0, 1.4, 1.6), **bras(-152, 10), "fx_runes*": 1.05}, arret), (.42, {"boule": (-24, 0, 0), "body@": (0, 1.8, 2), **bras(-160, 8), "fx_runes*": 1.08}),
    (.54, {"boule": (30, 0, 0), "body@": (0, -1.6, -4), **bras(-34, -4), "fx_runes*": 1.1}, elan), (.68, {"boule": (26, 0, 0), "body@": (0, -1.4, -3.6), **bras(-38, -2)}, arret), (1, {})], .54)
# roulade : il tourne sur place, part comme un boulet, rebondit et se déplie
M.par_cles("pounce_prepare", .6, [(0, {}), (.15, {**RENTRE, "body@": (0, BAS, 1), "boule": (-25, 0, 0)}, arret), (.6, {**RENTRE, "body@": (0, BAS, 2.5), "boule": (360, 0, 0), "fx_runes*": 1.06}, lambda u: u * u)])
M.par_cles("pounce_air", .7, [(0, {**RENTRE, "body@": (0, BAS + 1, 1), "boule": (0, 0, 0), "fx_runes*": 1.06}), (.7, {**RENTRE, "body@": (0, BAS + 1, 0), "boule": (585, 0, 0), "fx_runes*": 1.06}, droit)], tenir=True)
M.par_cles("pounce_land", 1.0, [(0, {**RENTRE, "body@": (0, BAS - .6, 0), "boule": (0, 0, 0), "fx_runes*": 1.05}), (.2, {**RENTRE, "body@": (0, BAS + 5, -1), "boule": (190, 0, 0)}, arret), (.4, {**RENTRE, "body@": (0, BAS - .4, -1), "boule": (330, 0, 0)}, elan),
                                (.62, {"body@": (0, 1, 0), "boule": (372, 0, 0), **bras(-40, 34)}, arret), (.8, {"body@": (0, -.7, 0), "boule": (354, 0, 0), **bras(4, 10)}), (1.0, {"boule": (360, 0, 0)})])
# il jaillit du sol en tournant, puis se déplie
M.par_cles("spawn", 1.2, [(0, {**RENTRE, "body@": (0, -27, 0), "boule": (0, 0, 0)}), (.45, {**RENTRE, "body@": (0, 7, 0), "boule": (290, 0, 0), "fx_runes*": 1.08}, arret), (.68, {**RENTRE, "body@": (0, BAS - .5, 0), "boule": (365, 0, 0), "fx_runes*": 1.05}, elan),
                          (.86, {"body@": (0, 1.4, 0), "boule": (345, 0, 0), **bras(-60, 44)}, arret), (1.02, {"body@": (0, -.6, 0), "boule": (366, 0, 0), **bras(6, 10)}), (1.2, {"boule": (360, 0, 0)})])
M.impacts["spawn"] = [9]
# mort : il chancelle, ses bras lâchent, il roule sur le dos et ses runes s'éteignent
VIDE = {"arm_right@": (3, -8, 1), "arm_left@": (-3, -8, 2), "arm_right": (-20, 0, 82), "arm_left": (12, 0, -86)}
M.par_cles("death", 1.7, [(0, {"fx_runes*": 1.02}), (.18, {"boule": (-26, 8, 6), "body@": (0, .8, 3), **bras(-70, 40), "fx_runes*": 1.1}, arret), (.42, {"boule": (10, -6, -8), "body@": (0, 0, 1), **bras(-10, 30), "fx_runes*": 1.0}),
                          (.75, {"boule": (-60, 0, -10), "body@": (0, BAS, 4), **VIDE, "fx_runes*": 1.03, "foot_right*": .6, "foot_left*": .6}, elan), (1.1, {"boule": (-128, 0, -14), "body@": (0, BAS, 9), **VIDE, "fx_runes*": .96, "foot_right*": 0, "foot_left*": 0}, arret),
                          (1.35, {"boule": (-112, 0, -12), "body@": (0, BAS, 8), **VIDE, "fx_runes*": 1.0, "foot_right*": 0, "foot_left*": 0}), (1.7, {"boule": (-116, 0, -12), "body@": (0, BAS - .4, 8.2), **VIDE, "fx_runes*": .8, "foot_right*": 0, "foot_left*": 0})], tenir=True)
M.enregistrer(SORTIE / "rouleroc.bbmodel")
