"""L'alphabet runique de la Vallée des Golems : 26 signes inventés de 5 sur 7, et 12 petits signes de 3 sur 5.

Chaque signe remplace une lettre : les inscriptions de l'île se déchiffrent. `python runes.py alphabet.png` dessine la table.
"""
import sys

import numpy as np

_A = """
A ##### #...# #...# ..... #...# #...# #####
B ....# ...## ..#.# .#..# #...# ....# ....#
C #.#.# ..#.. ..#.. ..#.. ..#.. ..#.. #.#.#
D ##.## #...# ..... ..#.. ..... #...# ##.##
E ..#.. .#.#. #...# ..... #...# .#.#. ..#..
F .###. #...# #.#.# #.#.# #.#.# #...# .###.
G #.#.# #.#.# #.#.# #.#.# #.#.# ##### ..#..
H ..#.. .#.#. ..#.. ..#.. ..### ..#.. ..###
I ##### #...# #.#.# #...# ##### ..#.. ..#..
J ##### .#.#. .#.#. .#.#. .#.#. .#.#. ##.##
K ##### ..... .###. ..... ..#.. ..... #####
L #...# #...# ##.## .###. ##.## #...# #...#
M ##### #.... #.### #.#.# #.### #.... #####
N ##### ..... ##### ..#.. ..#.. ..#.. ..#..
O #...# .#.#. ..#.. ..... ..#.. .#.#. #...#
P #...# #...# #.#.# #...# #.#.# #...# #####
Q ###.# ....# ###.# ....# ###.# ....# ###.#
R ..#.. .#.#. #...# #.#.# #...# #...# #...#
S #...# #...# ##### ..#.. ..#.. #.#.# ..#..
T #.#.. #..#. #...# #...# #...# #..#. #.#..
U ##### ..#.. #.#.# #.#.# #.#.# ..#.. ..#..
V .#.#. ##### .#.#. .#.#. .#.#. ##### .#.#.
W ..#.. ..#.. #.#.# .#.#. #.#.# ..#.. ..#..
X #.... ##... #.#.. #..#. #.#.# #.... #....
Y #.### #.#.# #.#.# #.#.# #.#.# #.#.# ###.#
Z #...# ##.## #.#.# #...# #.#.# #...# #...#
"""
_P = """
### #.# #.# ### .#.
.## .#. .#. .#. ##.
### ..# .## .#. .#.
#.# ### .#. .#. ###
.#. #.# #.# ### .#.
#.. ### #.# #.# #.#
### .#. .#. #.# #.#
#.# #.# ### ..# ..#
#.. ##. #.# ##. #..
### #.. ### #.# ###
.#. .#. ### .#. ###
..# ### #.. ### ..#
"""
_lire = lambda rangs: np.array([[c == "#" for c in r] for r in rangs])
RUNES = {l.split()[0]: _lire(l.split()[1:]) for l in _A.strip().split("\n")}
POINT = _lire("..... ..... ..#.. .###. ..#.. ..... .....".split())      # la fin d'une phrase
PETITES = [_lire(l.split()) for l in _P.strip().split("\n")]


def agrandir(b, e):
    return np.repeat(np.repeat(b, e, 0), e, 1)


def mot(texte, vertical=False, ecart=2, e=1):
    """Une inscription, en ligne ou en colonne."""
    L = [POINT if c == "." else RUNES[c] for c in texte]
    v = np.zeros((ecart, 5) if vertical else (7, ecart), bool)
    out = [L[0]]
    for g in L[1:]:
        out += [v, g]
    return agrandir(np.concatenate(out, 0 if vertical else 1), e)


def cadre(h, l, b=None, marge=0):
    """Un filet rectangulaire de h sur l, avec un signe au milieu si on en donne un."""
    m = np.zeros((h, l), bool)
    m[marge, marge:l - marge] = m[h - 1 - marge, marge:l - marge] = True
    m[marge:h - marge, marge] = m[marge:h - marge, l - 1 - marge] = True
    if b is not None:
        y, x = (h - b.shape[0]) // 2, (l - b.shape[1]) // 2
        m[y:y + b.shape[0], x:x + b.shape[1]] |= b
    return m


if __name__ == "__main__":
    from PIL import Image, ImageDraw, ImageFont
    im = Image.new("RGB", (13 * 74 + 20, 2 * 128 + 20), (58, 60, 66))
    d = ImageDraw.Draw(im)
    police = ImageFont.load_default(20)
    for i, (c, b) in enumerate(RUNES.items()):
        x, y = 10 + (i % 13) * 74, 14 + (i // 13) * 128
        for r, k in np.argwhere(b):
            d.rectangle([x + 12 + k * 10, y + r * 10, x + 21 + k * 10, y + r * 10 + 9], fill=(246, 214, 236))
        d.text((x + 37, y + 90), c, fill=(190, 192, 200), font=police, anchor="mm")
    im.save(sys.argv[1])
