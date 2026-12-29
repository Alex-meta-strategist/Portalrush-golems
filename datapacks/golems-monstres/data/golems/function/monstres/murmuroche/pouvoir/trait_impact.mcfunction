# Murmuroche. L'éclat se brise.
execute positioned ~ ~-1 ~ as @e[type=#moteur:cibles,tag=moteur.proie,distance=..1.8] run function moteur:frapper {degats:1.5,magie:100,element:"end",par:"@n[type=minecraft:husk,tag=golems.monstres.murmuroche,distance=..48]"}
particle minecraft:block{block_state:"minecraft:calcite"} ~ ~ ~ .3 .3 .3 0.1 26 normal @a[distance=..64]
particle minecraft:end_rod ~ ~ ~ .2 .2 .2 0.08 12 normal @a[distance=..64]
playsound minecraft:block.amethyst_block.break hostile @a[distance=..48] ~ ~ ~ 1.4 0.7
kill @s
