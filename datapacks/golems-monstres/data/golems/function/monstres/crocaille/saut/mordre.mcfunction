# Crocaille. Morsure en vol.
tag @s add moteur.frappeur
execute positioned ^ ^.6 ^1.1 as @e[type=#moteur:cibles,distance=..2.0] run function moteur:frapper {degats:1.4,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.evoker_fangs.attack hostile @a[distance=..48] ~ ~ ~ 1.2 0.7
