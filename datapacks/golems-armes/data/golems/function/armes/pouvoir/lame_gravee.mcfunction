# Lame Gravée : au quatrième coup porté, la rune explose.
scoreboard players add @s golems.armes.coups 1
execute at @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run particle minecraft:enchant ~ ~1.2 ~ .3 .5 .3 0.6 14 normal @a[distance=..64]
execute if score @s golems.armes.coups matches ..3 run return 0
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players set @s golems.armes.coups 0
tag @s add golems.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] add golems.armes.source
execute at @n[tag=golems.armes.source,distance=..8] run function golems:armes/pouvoir/lame_gravee/explosion
tag @e[tag=golems.armes.source,distance=..12] remove golems.armes.source
tag @s remove golems.armes.porteur
