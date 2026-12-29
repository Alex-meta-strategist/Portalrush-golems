# Exécutée à la position de la cible frappée.
particle minecraft:block{block_state:"minecraft:stone"} ~ ~1 ~ .5 .4 .5 0.2 24 normal @a[distance=..64]
execute as @e[type=#golems:armes/ennemis,tag=!golems.armes.source,distance=..3.5,limit=4,sort=nearest] run damage @s 2 minecraft:thrown by @p[tag=golems.armes.porteur]
