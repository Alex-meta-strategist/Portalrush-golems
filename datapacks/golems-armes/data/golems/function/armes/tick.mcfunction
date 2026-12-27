scoreboard players add #t golems.armes.var 1
execute as @a[scores={golems.armes.clic=1..}] at @s run function golems:armes/baton/lancer
execute if score #tirs golems.armes.var >= #t golems.armes.var as @e[type=minecraft:snowball,tag=golems.armes.tir] at @s run function golems:armes/baton/vol
