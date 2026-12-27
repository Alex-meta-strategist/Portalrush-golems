# L'éclat se brise. Il ne blesse ni les joueurs ni les villageois.
execute store result score #tir golems.armes.var run data get entity @s Owner[0]
execute as @a if score @s golems.armes.lanceur = #tir golems.armes.var run tag @s add golems.armes.porteur
execute positioned ~ ~-1 ~ as @e[type=!#golems:armes/intouchables,distance=..2.6] run damage @s 10 minecraft:thrown by @p[tag=golems.armes.porteur]
tag @a remove golems.armes.porteur
particle minecraft:block{block_state:"minecraft:calcite"} ~ ~ ~ .3 .3 .3 0.1 26 normal @a[distance=..64]
particle minecraft:end_rod ~ ~ ~ .25 .25 .25 0.08 14 normal @a[distance=..64]
playsound minecraft:block.amethyst_block.break player @a[distance=..48] ~ ~ ~ 1.4 0.8
kill @s
