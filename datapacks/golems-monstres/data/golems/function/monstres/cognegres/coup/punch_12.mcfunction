# Cognegrès. Action « punch », tick 12.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^1.9 as @e[type=#moteur:cibles,distance=..2.1] run function moteur:frapper {degats:1.7,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.iron_golem.attack hostile @a[distance=..48] ~ ~ ~ 1 0.8
