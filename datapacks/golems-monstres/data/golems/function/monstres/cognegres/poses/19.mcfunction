# Cognegrès, animation « death », pose 19
scoreboard players set @s moteur.pose 20
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.7734f,-2.0218f,1.3269f],left_rotation:[-0.6542f,0.2057f,0.0688f,0.7246f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.359f,-2.1276f,2.1633f],left_rotation:[-0.6791f,0.2032f,0.0759f,0.7013f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.7026f,-2.2582f,1.3539f],left_rotation:[-0.6126f,-0.3102f,-0.3208f,0.6523f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0846f,-2.231f,1.8627f],left_rotation:[-0.6566f,-0.2871f,-0.3417f,0.608f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.956 ~ #minecraft:air run tp @s ~ ~-0.5 ~
