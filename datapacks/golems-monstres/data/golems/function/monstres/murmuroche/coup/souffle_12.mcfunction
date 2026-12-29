# Murmuroche. Action « souffle », tick 12.
tag @s add moteur.frappeur
execute positioned ^ ^1.2 ^1.4 as @e[type=#moteur:cibles,distance=..2.8] run function moteur:frapper {degats:1.3,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.breeze.shoot hostile @a[distance=..48] ~ ~ ~ 1 0.8
particle minecraft:enchant ^ ^1.2 ^1.6 1 .6 1 0.8 40 normal @a[distance=..64]
particle minecraft:cloud ^ ^.4 ^1.6 .8 .2 .8 0.08 14 normal @a[distance=..64]
