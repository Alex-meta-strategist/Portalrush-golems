# Descend jusqu'au sol : si la proie est en l'air, le pilier part quand même de la terre.
scoreboard players add #pas moteur.var 1
execute if score #pas moteur.var matches 16.. run return 0
execute if block ~ ~-1 ~ #moteur:traversable positioned ~ ~-1 ~ run return run function golems:monstres/murmuroche/pouvoir/pilier_sol
summon minecraft:marker ~ ~ ~ {Tags:["golems.monstres.pilier","moteur.neuf"]}
execute as @n[type=minecraft:marker,tag=golems.monstres.pilier,tag=moteur.neuf] run scoreboard players operation @s golems.monstres.fin = #t moteur.var
execute as @n[type=minecraft:marker,tag=golems.monstres.pilier,tag=moteur.neuf] run scoreboard players add @s golems.monstres.fin 18
tag @e[type=minecraft:marker,tag=golems.monstres.pilier] remove moteur.neuf
scoreboard players operation #pil moteur.var = #t moteur.var
scoreboard players add #pil moteur.var 30
playsound minecraft:block.beacon.activate hostile @a[distance=..48] ~ ~ ~ 1 1.8
