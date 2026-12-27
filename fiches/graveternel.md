# Gravéternel

![Gravéternel](../images/graveternel.png)

Le chef. Il porte les noms de tous les Graveurs.

| | |
|---|---|
| Points de vie | 620 |
| Armure | 10 |
| Se réveille | quand on entre sur le parvis de la Grande Pierre |
| Où | 1 dans la vallée |

## Attaques

| Attaque | Dégâts | Quand |
|---|---|---|
| Coup de marteau | 14 | à moins de 4,8 blocs |
| Balayage | 12 | à moins de 4,8 blocs, très large |
| Séisme | 15, puis 7 pour l'onde | à moins de 8,5 blocs. L'onde s'évite en sautant |
| Quatre piliers | 8 chacun | à distance, il faut rester en mouvement |
| Réveil |  | sous 380 points de vie : quatre [Roulerocs](rouleroc.md) et un cercle de six piliers. Il en rappelle ensuite, mais jamais plus de quatre à la fois. Ils tombent en miettes avec lui |

## Butin

- Diamants (4 à 8)
- Lingots d'or (6 à 14)
- Fragments de netherite (2 à 3)
- Pommes dorées (2 à 4)
- Éclats d'écho (1 à 3)

## Pour le faire apparaître

```
/function golems:monstres/invoquer/graveternel
```

Modèle : [`blockbench/monstres/graveternel.bbmodel`](../blockbench/monstres/graveternel.bbmodel), dessiné par `blockbench/recettes/graveternel.py`.
