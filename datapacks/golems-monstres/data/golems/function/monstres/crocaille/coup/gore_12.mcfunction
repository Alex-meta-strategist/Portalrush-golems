# Crocaille. Action « gore », tick 12.
tag @s add moteur.frappeur
execute positioned ^ ^.9 ^2.1 as @e[type=#moteur:cibles,distance=..2.1] run damage @s 8 minecraft:mob_attack by @n[tag=moteur.frappeur]
tag @s remove moteur.frappeur
playsound minecraft:entity.iron_golem.attack hostile @a[distance=..48] ~ ~ ~ 1 1.1
particle minecraft:block{block_state:"minecraft:stone"} ^ ^.6 ^2.1 .4 .3 .4 0.1 18 normal @a[distance=..64]
