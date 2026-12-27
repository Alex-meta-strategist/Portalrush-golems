# Cognegrès, animation « death », pose 18
scoreboard players set @s moteur.pose 19
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0012f,-2.12111f,1.2298f],left_rotation:[0.6844f,-0.0598f,-0.0497f,0.725f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.2135f,-2.34151f,1.4765f],left_rotation:[0.5917f,-0.2677f,-0.2792f,0.7073f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.2964f,-2.29691f,0.0403f],left_rotation:[-0.4881f,-0.0003f,0.0595f,-0.8708f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3171f,-2.32481f,-0.2608f],left_rotation:[-0.8496f,0.0286f,0.0522f,-0.5241f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.2857f,-2.32871f,0.0304f],left_rotation:[0.5448f,-0.0473f,-0.0098f,0.8372f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3068f,-2.33061f,-0.2792f],left_rotation:[0.8606f,-0.0467f,0.0123f,0.507f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.956 ~ #minecraft:air run tp @s ~ ~-0.5 ~
