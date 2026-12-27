# Gravéternel. Action « cleave », tick 16.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^3.8 as @e[type=#moteur:cibles,distance=..2.5] run damage @s 14 minecraft:mob_attack by @n[tag=moteur.frappeur]
execute positioned ^ ^1.2 ^1.6 as @e[type=#moteur:cibles,distance=..2.3] run damage @s 11 minecraft:mob_attack by @n[tag=moteur.frappeur]
tag @s remove moteur.frappeur
playsound minecraft:block.anvil.land hostile @a[distance=..48] ~ ~ ~ 0.7 0.4
playsound minecraft:entity.generic.explode hostile @a[distance=..48] ~ ~ ~ 0.8 0.9
particle minecraft:block{block_state:"minecraft:stone"} ^ ^.1 ^4 1 .1 1 0.2 60 normal @a[distance=..64]
