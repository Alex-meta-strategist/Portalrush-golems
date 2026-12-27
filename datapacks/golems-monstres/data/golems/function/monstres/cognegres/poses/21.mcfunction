# Cognegrès, animation « death », pose 21
scoreboard players set @s moteur.pose 22
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0026f,-2.26678f,0.1491f],left_rotation:[0.6012f,-0.0263f,-0.0348f,0.7979f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0003f,-2.10368f,1.2277f],left_rotation:[0.6796f,-0.0596f,-0.0498f,0.7294f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.2074f,-2.31978f,1.4817f],left_rotation:[0.5823f,-0.2635f,-0.2765f,0.7177f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.3187f,-2.33198f,-0.3892f],left_rotation:[0.6428f,0f,0f,0.766f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.3187f,-2.33198f,-0.4046f],left_rotation:[0.6428f,0f,0f,0.766f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.956 ~ #minecraft:air run tp @s ~ ~-0.5 ~
