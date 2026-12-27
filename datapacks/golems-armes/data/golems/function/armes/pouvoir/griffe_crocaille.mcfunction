# Griffe de Crocaille : des éclats partent sur les ennemis voisins de la cible.
tag @s add golems.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] add golems.armes.source
execute at @n[tag=golems.armes.source,distance=..8] run function golems:armes/pouvoir/griffe_crocaille/eclats
tag @e[tag=golems.armes.source,distance=..12] remove golems.armes.source
tag @s remove golems.armes.porteur
