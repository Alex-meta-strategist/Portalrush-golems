# Murmuroche, animation « death », pose 13
scoreboard players set @s moteur.pose 32
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0092f,-2.90478f,1.5025f],left_rotation:[0.6554f,-0.0286f,-0.0329f,0.754f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0151f,-2.85348f,-0.1277f],left_rotation:[0.642f,-0.0055f,-0.0599f,0.7643f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0222f,-2.88178f,-0.3304f],left_rotation:[0.6529f,-0.0261f,-0.0359f,0.7562f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.413 ~ #minecraft:air run tp @s ~ ~-0.5 ~
