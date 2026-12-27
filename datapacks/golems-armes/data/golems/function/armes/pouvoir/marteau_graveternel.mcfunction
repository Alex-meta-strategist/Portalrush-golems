# Marteau du Gravéternel : une onde de choc, toutes les 5 secondes au plus.
execute if score @s golems.armes.onde > #t golems.armes.var run return 0
# cible déjà morte : l'onde est gardée pour le prochain coup
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players operation @s golems.armes.onde = #t golems.armes.var
scoreboard players add @s golems.armes.onde 100
tag @s add golems.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] add golems.armes.source
execute at @n[tag=golems.armes.source,distance=..8] run function golems:armes/pouvoir/marteau_graveternel/onde
tag @e[tag=golems.armes.source,distance=..12] remove golems.armes.source
tag @s remove golems.armes.porteur
