# Gravéternel. Action « seisme », tick 28.
tag @s add moteur.frappeur
execute positioned ^ ^.8 ^3.4 as @e[type=#moteur:cibles,distance=..3.0] run function moteur:frapper {degats:3.2,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.generic.explode hostile @a[distance=..48] ~ ~ ~ 1.4 0.6
playsound minecraft:block.anvil.land hostile @a[distance=..48] ~ ~ ~ 0.9 0.3
particle minecraft:block{block_state:"minecraft:deepslate"} ^ ^.1 ^3.4 1.4 .1 1.4 0.25 90 normal @a[distance=..64]
function golems:monstres/graveternel/pouvoir/onde_1
