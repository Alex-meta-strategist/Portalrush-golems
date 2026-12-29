# Rouleroc. Action « tape », tick 12.
tag @s add moteur.frappeur
execute positioned ^ ^.5 ^1.5 as @e[type=#moteur:cibles,distance=..1.8] run function moteur:frapper {degats:1.5,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:block.stone.break hostile @a[distance=..48] ~ ~ ~ 1.2 0.7
particle minecraft:block{block_state:"minecraft:stone"} ^ ^.1 ^1.4 .5 .1 .5 0.15 20 normal @a[distance=..64]
