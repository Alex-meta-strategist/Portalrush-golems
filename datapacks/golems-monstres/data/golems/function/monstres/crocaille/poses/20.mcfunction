# Crocaille, animation « death », pose 8
scoreboard players set @s moteur.pose 21
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0685f,-0.86949f,1.1457f],left_rotation:[0.1125f,-0.0593f,0.1359f,0.9825f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0129f,-1.15849f,1.1148f],left_rotation:[0.1125f,-0.0593f,0.1359f,0.9825f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.748 ~ #minecraft:air run tp @s ~ ~-0.5 ~
