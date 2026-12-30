# Le pilier sort de terre : image, dégâts, et la proie est lancée en l'air.
summon minecraft:item_display ~ ~-1.9 ~ {Tags:["moteur.ephemere","moteur.neuf"],teleport_duration:3,view_range:2f,brightness:{sky:15,block:6},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"golems:monstres/murmuroche/pilier_sol"}},transformation:{translation:[0f,0.8125f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players operation @n[type=minecraft:item_display,tag=moteur.ephemere,tag=moteur.neuf] moteur.fin = #t moteur.var
scoreboard players add @n[type=minecraft:item_display,tag=moteur.ephemere,tag=moteur.neuf] moteur.fin 24
scoreboard players operation #pil_fin moteur.var = #t moteur.var
scoreboard players add #pil_fin moteur.var 40
scoreboard players operation #eph moteur.var > #pil_fin moteur.var
execute as @n[type=minecraft:item_display,tag=moteur.ephemere,tag=moteur.neuf] at @s run tp @s ~ ~1.9 ~
tag @e[type=minecraft:item_display,tag=moteur.ephemere] remove moteur.neuf
effect give @a[tag=moteur.proie,distance=..1.8] minecraft:levitation 1 3 true
execute positioned ~ ~.6 ~ as @e[type=#moteur:cibles,distance=..1.9] run function moteur:frapper {degats:1.9,magie:50,element:"end",par:"@n[type=minecraft:husk,tag=moteur.monstre,distance=..48]"}
playsound minecraft:entity.generic.explode hostile @a[distance=..48] ~ ~ ~ 0.8 1.1
playsound minecraft:block.deepslate.break hostile @a[distance=..48] ~ ~ ~ 1.6 0.5
particle minecraft:block{block_state:"minecraft:tuff"} ~ ~.3 ~ .8 .5 .8 0.2 60 normal @a[distance=..64]
particle minecraft:enchant ~ ~1.4 ~ .6 .8 .6 1 40 normal @a[distance=..64]
kill @s
