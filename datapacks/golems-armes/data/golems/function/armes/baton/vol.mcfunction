# À chaque tick, exécutée par l'éclat.
particle minecraft:end_rod ~ ~.15 ~ .05 .05 .05 .01 2 force @a[distance=..64]
particle minecraft:enchant ~ ~.15 ~ .1 .1 .1 .4 3 force @a[distance=..64]
execute positioned ~ ~-1 ~ if entity @e[type=!#golems:armes/intouchables,distance=..1.9] run return run function golems:armes/baton/impact
execute positioned ~ ~-1 ~ if entity @e[type=minecraft:ravager,distance=..2.6] run return run function golems:armes/baton/impact
execute store result score #fin golems.armes.var run data get entity @s Item.components."minecraft:custom_data".lance_a
scoreboard players add #fin golems.armes.var 40
execute if score #fin golems.armes.var <= #t golems.armes.var run kill @s
