# Gravéternel. Action « sweep », tick 19.
tag @s add moteur.frappeur
execute positioned ^2 ^1.4 ^2.4 as @e[type=#moteur:cibles,distance=..2.4] run function moteur:frapper {degats:2.5,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
execute positioned ^ ^1.4 ^3.2 as @e[type=#moteur:cibles,distance=..2.6] run function moteur:frapper {degats:2.5,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
execute positioned ^-2 ^1.4 ^2.4 as @e[type=#moteur:cibles,distance=..2.4] run function moteur:frapper {degats:2.5,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.iron_golem.attack hostile @a[distance=..48] ~ ~ ~ 1.6 0.5
particle minecraft:sweep_attack ^ ^1.4 ^3.2 1.6 .2 .8 0 6 normal @a[distance=..64]
