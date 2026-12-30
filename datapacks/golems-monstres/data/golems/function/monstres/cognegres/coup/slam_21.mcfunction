# Cognegrès. Action « slam », tick 21.
tag @s add moteur.frappeur
execute positioned ^ ^.6 ^2 as @e[type=#moteur:cibles,distance=..2.8] run function moteur:frapper {degats:1.8,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.generic.explode hostile @a[distance=..48] ~ ~ ~ 0.6 1.2
playsound minecraft:block.anvil.land hostile @a[distance=..48] ~ ~ ~ 0.4 0.5
particle minecraft:block{block_state:"minecraft:cobblestone"} ^ ^.1 ^2 1 .1 1 0.15 44 normal @a[distance=..64]
particle minecraft:crit ^ ^.4 ^2 .7 .3 .7 0.3 16 normal @a[distance=..64]
