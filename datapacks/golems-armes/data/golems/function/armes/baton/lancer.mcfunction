# Bâton Murmurant : clic droit, un éclat gravé par seconde.
scoreboard players set @s golems.armes.clic 0
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"golems:baton_murmurant"}] run return 0
execute if score @s golems.armes.onde > #t golems.armes.var run return 0
scoreboard players operation @s golems.armes.onde = #t golems.armes.var
scoreboard players add @s golems.armes.onde 20
execute anchored eyes positioned ^-.25 ^-.2 ^.9 run summon minecraft:snowball ~ ~ ~ {Tags:["golems.armes.tir","golems.armes.neuf"],NoGravity:1b,Item:{id:"minecraft:amethyst_shard",count:1,components:{"minecraft:item_model":"golems:monstres/murmuroche/fx_trait"}}}
data modify entity @n[type=minecraft:snowball,tag=golems.armes.tir,tag=golems.armes.neuf] Owner set from entity @s UUID
execute store result score @s golems.armes.lanceur run data get entity @s UUID[0]
execute rotated as @s positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^1.7 {Tags:["golems.armes.vecteur"]}
data modify entity @n[type=minecraft:snowball,tag=golems.armes.tir,tag=golems.armes.neuf] Motion set from entity @e[type=minecraft:marker,tag=golems.armes.vecteur,limit=1] Pos
kill @e[type=minecraft:marker,tag=golems.armes.vecteur]
execute store result entity @n[type=minecraft:snowball,tag=golems.armes.tir,tag=golems.armes.neuf] Item.components."minecraft:custom_data".lance_a int 1 run scoreboard players get #t golems.armes.var
scoreboard players operation #tirs golems.armes.var = #t golems.armes.var
scoreboard players add #tirs golems.armes.var 60
tag @e[type=minecraft:snowball,tag=golems.armes.tir] remove golems.armes.neuf
playsound minecraft:block.amethyst_cluster.break player @a[distance=..48] ~ ~ ~ 1.2 0.8
