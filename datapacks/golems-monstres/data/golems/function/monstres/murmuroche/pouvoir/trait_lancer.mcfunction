# Murmuroche. Lance un éclat gravé vers la proie.
tag @n[tag=moteur.proie,distance=..40] add golems.monstres.visee
execute unless entity @n[tag=golems.monstres.visee,distance=..64] run return 0
execute positioned ^.8 ^2.1 ^1.2 run summon minecraft:snowball ~ ~ ~ {Tags:["golems.monstres.trait","moteur.neuf"],NoGravity:1b,Item:{id:"minecraft:amethyst_shard",count:1,components:{"minecraft:item_model":"golems:monstres/murmuroche/fx_trait"}}}
execute as @n[type=minecraft:snowball,tag=golems.monstres.trait,tag=moteur.neuf] at @s facing entity @n[tag=golems.monstres.visee,distance=..64] eyes positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^.95 {Tags:["moteur.vecteur"]}
data modify entity @n[type=minecraft:snowball,tag=golems.monstres.trait,tag=moteur.neuf] Motion set from entity @e[type=minecraft:marker,tag=moteur.vecteur,limit=1] Pos
execute store result entity @n[type=minecraft:snowball,tag=golems.monstres.trait,tag=moteur.neuf] Item.components."minecraft:custom_data".lance_a int 1 run scoreboard players get #t moteur.var
scoreboard players operation #trait moteur.var = #t moteur.var
scoreboard players add #trait moteur.var 60
kill @e[type=minecraft:marker,tag=moteur.vecteur]
tag @e[type=minecraft:snowball,tag=golems.monstres.trait] remove moteur.neuf
tag @e[tag=golems.monstres.visee,distance=..80] remove golems.monstres.visee
playsound minecraft:block.amethyst_cluster.break hostile @a[distance=..48] ~ ~ ~ 1.4 0.6
playsound minecraft:entity.arrow.shoot hostile @a[distance=..48] ~ ~ ~ 1 0.5
particle minecraft:enchant ^.8 ^2.2 ^1.4 .2 .2 .2 0.8 24 normal @a[distance=..64]
