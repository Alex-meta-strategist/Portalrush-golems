# Cognegrès. Action « swing », tick 14.
tag @s add moteur.frappeur
execute positioned ^ ^1.1 ^1.8 as @e[type=#moteur:cibles,distance=..2.4] run function moteur:frapper {degats:1.3,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.iron_golem.attack hostile @a[distance=..48] ~ ~ ~ 1 0.9
