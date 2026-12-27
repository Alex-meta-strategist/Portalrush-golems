# Gravéternel. Pose un Rouleroc sur le sol le plus proche d'ici, sauf si quatre sont déjà là.
scoreboard players set #r moteur.var 0
execute as @e[type=minecraft:item_display,tag=golems.monstres.renfort,scores={moteur.mort=0},distance=..80] run scoreboard players add #r moteur.var 1
execute if score #r moteur.var matches 4.. run return 0
execute if block ~ ~ ~ #moteur:traversable if block ~ ~1 ~ #moteur:traversable unless block ~ ~-1 ~ #moteur:traversable positioned ~ ~ ~ run return run function golems:monstres/graveternel/pouvoir/renfort
execute if block ~ ~1 ~ #moteur:traversable if block ~ ~2 ~ #moteur:traversable unless block ~ ~ ~ #moteur:traversable positioned ~ ~1 ~ run return run function golems:monstres/graveternel/pouvoir/renfort
execute if block ~ ~-1 ~ #moteur:traversable if block ~ ~ ~ #moteur:traversable unless block ~ ~-2 ~ #moteur:traversable positioned ~ ~-1 ~ run return run function golems:monstres/graveternel/pouvoir/renfort
execute if block ~ ~2 ~ #moteur:traversable if block ~ ~3 ~ #moteur:traversable unless block ~ ~1 ~ #moteur:traversable positioned ~ ~2 ~ run return run function golems:monstres/graveternel/pouvoir/renfort
execute if block ~ ~-2 ~ #moteur:traversable if block ~ ~-1 ~ #moteur:traversable unless block ~ ~-3 ~ #moteur:traversable positioned ~ ~-2 ~ run return run function golems:monstres/graveternel/pouvoir/renfort
execute if block ~ ~-3 ~ #moteur:traversable if block ~ ~-2 ~ #moteur:traversable unless block ~ ~-4 ~ #moteur:traversable positioned ~ ~-3 ~ run return run function golems:monstres/graveternel/pouvoir/renfort
# aucune place libre : il sort sous les pieds du chef
execute at @s run function golems:monstres/graveternel/pouvoir/renfort
