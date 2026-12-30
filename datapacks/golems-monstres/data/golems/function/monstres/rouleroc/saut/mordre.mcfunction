# Rouleroc. Morsure en vol.
tag @s add moteur.frappeur
execute positioned ^ ^.6 ^.9 as @e[type=#moteur:cibles,distance=..1.8] run function moteur:frapper {degats:1.5,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.iron_golem.attack hostile @a[distance=..48] ~ ~ ~ 1 1.4
