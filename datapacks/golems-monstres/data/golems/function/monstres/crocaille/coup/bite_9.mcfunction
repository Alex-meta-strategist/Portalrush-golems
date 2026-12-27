# Crocaille. Action « bite », tick 9.
tag @s add moteur.frappeur
execute positioned ^ ^.8 ^1.9 as @e[type=#moteur:cibles,distance=..1.9] run damage @s 6 minecraft:mob_attack by @n[tag=moteur.frappeur]
tag @s remove moteur.frappeur
playsound minecraft:entity.evoker_fangs.attack hostile @a[distance=..48] ~ ~ ~ 0.9 0.8
