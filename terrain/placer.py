"""Pose les golems, les coffres et le chef : part d'endroits approximatifs, trouve la vraie place libre la plus proche, remplit ile.json.

    python placer.py        (après fabriquer_vallee.py, avant generer_ile.py)

Une place n'est retenue que si l'on peut y aller à pied depuis le départ.
"""
import json
from collections import deque
from pathlib import Path

import numpy as np

from fabriquer_vallee import C, COEUR, DEPART, sentier

ICI = Path(__file__).resolve().parent.parent
GOLEMS = {
    "crocaille": [("La meute du promontoire", [(2, 90), (8, 86), (-6, 88)]), ("La meute du grand cube", [(42, 40), (46, 31), (39, 28)]), ("La meute de l'anneau couché", [(-72, 118), (-66, 112), (-76, 110)]),
                  ("La meute du triangle", [(-58, -18), (-54, -26), (-60, -34)]), ("La meute des hauteurs", [(92, 54), (99, 58), (97, 47)]), ("La meute de la porte", [(26, -62), (33, -70), (24, -72)])],
    "cognegres": [("La sortie de l'allée", [(8, 42), (27, 42)]), ("Le Cercle", [(9, 20), (29, 16), (19, 5)]), ("Devant l'Atelier", [(-91, 42), (-91, 54)]), ("Au pied de la pyramide renversée", [(48, -12)]),
                  ("La Porte", [(-36, -68), (-10, -68)]), ("Le parvis", [(-12, -99), (13, -99)])],
    "murmuroche": [("Le Cercle", [(19, 18)]), ("L'anneau debout", [(-34, 8)]), ("Les pierres suspendues", [(22, -30), (28, -84)]), ("Le chemin de la Porte", [(-22, -56)]), ("La stèle du nord", [(-42, -120)]), ("Les hauteurs", [(80, -72), (104, 90)]), ("Le prisme", [(-58, 82)])],
}
COFFRES = [("rocaille", 52, 40), ("rocaille", -30, 97), ("rocaille", -72, 102), ("rocaille", -64, -24), ("rocaille", 102, 40), ("rocaille", 44, -62), ("murmures", -40, 10), ("murmures", 34, -84), ("murmures", 106, 90), ("murmures", -52, -120),
           ("atelier", 58, -8), ("atelier", -36, -78), ("grande_pierre", 0, -139), ("grande_pierre", 11, -128)]


def main():
    T = np.load(ICI.parent / "terrain-golems.npz")
    V, M, h, noms = T["volume"], T["formes"], T["haut"], list(T["noms"])
    S = ~np.isin(V, [i for i, b in enumerate(noms) if b in ("air", "moss_carpet")])
    NY, N, _ = V.shape

    def pieds(x, z, y):
        for yy in range(y + 1, y - 4, -1):
            if S[yy - 1, z, x] and not S[yy:yy + 3, z, x].any():
                return yy
    x0, z0 = int(round(float(sentier(np.array(float(DEPART)))))) + C, DEPART + C
    vu, q = {(x0, z0): int(h[z0, x0]) + 1}, deque([(x0, z0)])
    while q:
        x, z = q.popleft()
        for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            u, w = x + a, z + b
            if (u, w) not in vu and 0 <= u < N and 0 <= w < N and (y := pieds(u, w, vu[x, z])):
                vu[u, w] = y
                q.append((u, w))
    pris = []

    def libre(x, z, r, hauteur):
        y = vu.get((x, z))
        return y and all(abs(vu.get((x + a, z + b), 999) - y) <= 1 for a in range(-r, r + 1) for b in range(-r, r + 1)) and not S[y + 1:y + hauteur, z - r:z + r + 1, x - r:x + r + 1].any()

    def place(x, z, r, hauteur, ecart=2.5):
        for d2, u, w in sorted((a * a + b * b, x + a, z + b) for a in range(-14, 15) for b in range(-14, 15)):
            if libre(u, w, r, hauteur) and all(np.hypot(u - a, w - b) >= ecart for a, b in pris):
                pris.append((u, w))
                return u, vu[u, w], w
        raise SystemExit(f"Pas de place près de {x - C}, {z - C}")
    fiche = json.loads((ICI / "ile.json").read_text("utf8"))
    postes, coffres = [], []

    def poste(m, x, y, z, yaw):
        postes.append({"monstre": m, "x": x - C + .5, "y": y, "z": z - C + .5, "yaw": int(yaw)})
    vers = lambda x, z, u, w: (round(np.degrees(np.arctan2(-(u - x), w - z)) / 5) * 5 + 180) % 360 - 180

    xb, yb, zb = place(C, COEUR + C + 17, 2, 6)
    poste("graveternel", xb, yb, zb, 0)
    fiche["chef"] = {"monstre": "graveternel", "nom": "Gravéternel", "reveil": "Tous les noms se réveillent", "victoire": "Les noms sont enfin libres", "zone": {"x": .5, "y": yb, "z": COEUR + 12.5, "rayon": 27}}
    # les salles : on s'y place exactement
    ax, ay, az = (int(v) for v in T["atelier"])
    for m, dx, dz, yaw in (("cognegres", 4, -5, -90), ("cognegres", 4, 5, -90), ("cognegres", -4, 0, -90), ("murmuroche", 0, 0, -90)):
        poste(m, ax + dx, ay, az + dz, yaw)
        pris.append((ax + dx, az + dz))
    for dx, dz, sens, c in ((-10, -6, "east", "atelier"), (-10, 6, "east", "atelier"), (-10, 0, "east", "tresor"), (10, 8, "west", "atelier")):
        coffres.append({"x": ax + dx - C, "y": ay, "z": az + dz - C, "sens": sens, "contenu": c})
    for (px, py, pz, c), (m, cs) in zip(T["chambres"], ((("cognegres", "cognegres"), ("tresor", "atelier")), (("cognegres",), ("atelier",)))):
        for i, k in enumerate(m):
            poste(k, int(px) - 1, int(py), int(pz) + (-2 + 4 * i if len(m) > 1 else 0), -90)
            pris.append((int(px), int(pz)))
        for i, k in enumerate(cs):
            coffres.append({"x": int(px - c) - C, "y": int(py), "z": int(pz) + (-2 + 4 * i if len(cs) > 1 else 0) - C, "sens": "east", "contenu": k})
    for m, groupes in GOLEMS.items():
        for nom, L in groupes:
            for x, z in L:
                u, y, w = place(x + C, z + C, 1, 5 if m == "murmuroche" else 4, 3.2)
                zs = min(DEPART, w - C + 25)                                    # tourné vers le visiteur qui arrive par le chemin
                poste(m, u, y, w, vers(u - C, w - C, float(sentier(np.array(float(zs)))), zs))
    for contenu, x, z in COFFRES:                                               # adossé à une pierre taillée, ouvert vers le large
        choix = []
        for a in range(-16, 17):
            for b in range(-16, 17):
                u, w = x + C + a, z + C + b
                y = vu.get((u, w))
                if not y or V[y, w, u] or any(np.hypot(u - i, w - j) < 2 for i, j in pris):
                    continue
                for sens, dx, dz in (("east", 1, 0), ("west", -1, 0), ("south", 0, 1), ("north", 0, -1)):
                    if (M[y:y + 2, w - dz, u - dx] > 0).all() and S[y:y + 2, w - dz, u - dx].all() and vu.get((u + dx, w + dz)) == y and vu.get((u + 2 * dx, w + 2 * dz)):
                        choix.append((a * a + b * b, u, y, w, sens))
        if not choix:
            raise SystemExit(f"Pas de mur pour un coffre près de {x}, {z}")
        _, u, y, w, sens = min(choix)
        pris.append((u, w))
        coffres.append({"x": u - C, "y": y, "z": w - C, "sens": sens, "contenu": contenu})
    fiche["postes"], fiche["coffres"] = postes, coffres
    fiche["tentes"] = [{"nom": "L'Atelier des Graveurs", "x": ax - C, "y": ay, "z": az - C, "rayon": 17}, *[{"nom": n, "x": int(p[0]) - C, "y": int(p[1]), "z": int(p[2]) - C, "rayon": int(r)} for n, r, p in zip(("La Pyramide aux Serments", "La Petite Pyramide"), (16, 11), T["chambres"])],
                       {"nom": "La Grande Pierre", "x": 0, "y": yb, "z": COEUR, "rayon": 22}]
    t = json.dumps({k: v for k, v in fiche.items() if k not in ("tentes", "postes", "coffres")}, ensure_ascii=False, indent=2)[:-2]
    ligne = lambda k: f'  "{k}": [\n' + ",\n".join("    " + json.dumps(e, ensure_ascii=False) for e in fiche[k]) + "\n  ]"
    (ICI / "ile.json").write_text(t + ",\n" + ",\n".join(ligne(k) for k in ("tentes", "postes", "coffres")) + "\n}\n", "utf8")
    compte = {}
    for p in postes:
        compte[p["monstre"]] = compte.get(p["monstre"], 0) + 1
    print(compte, len(postes), "golems,", len(coffres), "coffres ; on peut marcher sur", round(100 * len(vu) / T["terre"].sum()), "% de l'île")
    for n in fiche["tentes"]:
        print(n["nom"], n["x"], n["y"], n["z"], "accessible" if any((n["x"] + C + a, n["z"] + C + b) in vu and abs(vu[n["x"] + C + a, n["z"] + C + b] - n["y"]) < 3 for a in range(-12, 13) for b in range(-12, 13)) else "PAS ACCESSIBLE")
    print("salles atteintes :", [(int(p[0]) - C, int(p[2]) - C, vu.get((int(p[0]), int(p[2]))) == p[1]) for p in [*T["chambres"], T["atelier"]]])


if __name__ == "__main__":
    main()
