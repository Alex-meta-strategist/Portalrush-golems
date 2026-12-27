# Exécutée à la position de la cible frappée.
execute as @e[type=#golems:armes/ennemis,tag=!golems.armes.source,distance=..3.2] run damage @s 10 minecraft:magic by @p[tag=golems.armes.porteur]
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as @n[tag=golems.armes.source,distance=..3] run damage @s 24 minecraft:magic by @p[tag=golems.armes.porteur]
particle minecraft:end_rod ~ ~1.2 ~ .6 .7 .6 0.12 50 normal @a[distance=..64]
particle minecraft:enchant ~ ~1.4 ~ 1 1 1 1.4 70 normal @a[distance=..64]
playsound minecraft:block.amethyst_block.break player @a[distance=..48] ~ ~ ~ 1.6 0.6
playsound minecraft:block.beacon.power_select player @a[distance=..48] ~ ~ ~ 0.8 1.7
