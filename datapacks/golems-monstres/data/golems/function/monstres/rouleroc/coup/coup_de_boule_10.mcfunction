# Rouleroc. Action « coup_de_boule », tick 10.
tag @s add moteur.frappeur
execute positioned ^ ^.7 ^1.6 as @e[type=#moteur:cibles,distance=..1.7] run function moteur:frapper {degats:1.3,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.iron_golem.attack hostile @a[distance=..48] ~ ~ ~ 0.8 1.5
particle minecraft:block{block_state:"minecraft:stone"} ^ ^.6 ^1.5 .3 .3 .3 0.1 12 normal @a[distance=..64]
