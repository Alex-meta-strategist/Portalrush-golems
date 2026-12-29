# Vallée des Golems, où les pierres gravées se souviennent

![La vallée](images/vallee.jpg)

La deuxième île de [Portalrush](https://github.com/Alex-meta-strategist/Portalrush). Une vallée de 350 blocs sur 350, semée de pierres géométriques couvertes de runes. Ses habitants, les Graveurs, avaient si peur d'oublier qu'ils ont tout donné à la pierre, même leur nom. Il ne reste que ce qu'ils ont gravé, et cela marche.

À lire : [l'histoire de l'île](histoire/histoire.md) et [la fiche de son peuple](histoire/peuple.md).

## Installer

1. Copie le contenu de `monde/` dans un nouveau dossier de `saves/`.
2. Dans son dossier `datapacks/`, copie les sept datapacks de `datapacks/`, puis les quatre du socle ([Portalrush](https://github.com/Alex-meta-strategist/Portalrush)).
3. Copie `resourcepacks/golems-textures` dans ton dossier `resourcepacks`, puis active-le dans Options > Packs de ressources.
4. Ouvre le monde. Les coffres se remplissent en quelques secondes.

Essayé avec Minecraft Horizon 26.4.1, en solo, et le socle Portalrush du 27 décembre 2026 (`27a06ff`). Pas encore essayé en multijoueur ni avec des shaders.

## Commandes

| Commande | Effet |
|---|---|
| `/function portalrush:menu` | Affiche le menu |
| `/function golems:depart` | Va au point de départ |
| `/function golems:reinitialiser` | Remet l'île à neuf : golems et coffres |
| `/function golems:armes/recevoir` | Donne les six armes |
| `/function golems:monstres/oeufs/recevoir` | Donne les œufs |
| `/function golems:histoire/recevoir` | Donne les cinq livres |

## Les golems

![Les golems](images/golems.png)

| Golem | Points de vie | Nombre | Rôle |
|---|---|---|---|
| [Crocaille](fiches/crocaille.md) | 70 | 18 | Bête de meute, attaque en bondissant |
| [Cognegrès](fiches/cognegres.md) | 75 | 18 | Ouvrier, lent et solide |
| [Murmuroche](fiches/murmuroche.md) | 80 | 10 | Stèle flottante, éclats et piliers à distance |
| [Gravéternel](fiches/graveternel.md) | 620 | 1 | Le chef |
| [Rouleroc](fiches/rouleroc.md) | 20 | 4 à la fois | Petit golem en boule, appelé par le chef |

![Le Cercle](images/cercle.jpg)

## Les armes

![Les six armes](images/armes.png)

| Arme | Dégâts | Pouvoir | Où |
|---|---|---|---|
| Griffe de Crocaille | 4,5 | Chaque coup projette des éclats sur les voisins | Coffres des Crocailles |
| Pique-Menhir | 6 | Frappe de très loin | Coffres des ateliers |
| Poing de Cognegrès | 7,5 | Envoie valser la cible et la sonne | Coffres des ateliers |
| Bâton Murmurant | 3 | Clic droit : lance un éclat gravé | Coffres des Murmuroches |
| Lame Gravée | 5 | Un coup sur quatre, la rune explose | L'Atelier et la grande pyramide |
| Marteau du Gravéternel | 9,5 | Toutes les 5 s, une onde de choc frappe et ralentit tout autour | Derrière la Grande Pierre |

## Le décor

![L'obélisque et son gardien](images/obelisque.jpg)

Les lieux et leur position sont dans [la fiche du peuple](histoire/peuple.md#les-lieux). 47 autres structures sont tirées au hasard. Plus on approche de la Grande Pierre, plus leurs runes sont allumées. Les runes sont un vrai alphabet, une lettre par signe :

![L'alphabet](images/alphabet.png)

## Changer quelque chose

| Pour changer | Va dans | Puis lance |
|---|---|---|
| La place d'un golem ou d'un coffre, le départ, le chef | `ile.json` | `generer_ile.py` du socle |
| La vie, les dégâts, les attaques d'un golem | `monstres.json` | `fabriquer_monstres.py` |
| Les chiffres d'une arme | `armes.json` | `fabriquer_armes.py` |
| Un modèle | `blockbench/` | `fabriquer_monstres.py` ou `fabriquer_armes.py` |
| Un pouvoir | les dossiers `pouvoir/` des datapacks | rien |
| Un coffre ou un livre | `loot_table/coffres/` et `loot_table/livres/` | rien |
| Le relief, le nombre de structures | `terrain/fabriquer_vallee.py`, après avoir déplacé `monde/` | ce script, puis `terrain/placer.py` |

## Équilibrage

Les points de vie et les dégâts de ce README sont ceux du jeu. Ils sont réglés après la fabrication des datapacks, par `serveur/equilibre/equilibre.py` du dépôt [Portalrush](https://github.com/Alex-meta-strategist/Portalrush) (la marque est dans `equilibre.json`). Les fiches `monstres.json` et `armes.json`, et les pages de `fiches/`, gardent les chiffres d'avant : si tu refabriques l'île, relance ensuite `bonus_armures.py`, puis `equilibre.py`.
