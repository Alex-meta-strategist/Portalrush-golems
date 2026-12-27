# Gravéternel. Cache sa barre de vie et renvoie ses renforts.
bossbar set golems:monstres/graveternel players
execute as @e[type=minecraft:item_display,tag=golems.monstres.renfort] at @s run function moteur:monstre/effacer
