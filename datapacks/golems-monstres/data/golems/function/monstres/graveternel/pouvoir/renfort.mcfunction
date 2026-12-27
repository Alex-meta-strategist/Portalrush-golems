# Gravéternel. Un Rouleroc jaillit du sol, ici.
function golems:monstres/invoquer/rouleroc
tag @n[type=minecraft:item_display,tag=golems.monstres.racine.rouleroc,tag=!golems.monstres.renfort,distance=..6] add golems.monstres.renfort
particle minecraft:block{block_state:"minecraft:cobblestone"} ~ ~.4 ~ .8 .4 .8 0.2 60 normal @a[distance=..64]
