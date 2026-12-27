# Murmuroche. À chaque tick, exécutée par l'éclat.
particle minecraft:end_rod ~ ~.15 ~ .06 .06 .06 .01 2 force @a[distance=..64]
particle minecraft:enchant ~ ~.15 ~ .1 .1 .1 .4 4 force @a[distance=..64]
execute positioned ~ ~-1 ~ if entity @e[type=#moteur:cibles,tag=moteur.proie,distance=..1.6] run return run function golems:monstres/murmuroche/pouvoir/trait_impact
execute store result score #fin moteur.var run data get entity @s Item.components."minecraft:custom_data".lance_a
scoreboard players add #fin moteur.var 50
execute if score #fin moteur.var <= #t moteur.var run kill @s
