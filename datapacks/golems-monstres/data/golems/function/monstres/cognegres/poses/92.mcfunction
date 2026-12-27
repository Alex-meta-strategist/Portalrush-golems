# Cognegrès, animation « swing », pose 15
scoreboard players set @s moteur.pose 93
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.8366f,-0.99016f,0.1443f],left_rotation:[0.026f,-0.0136f,0.1036f,0.9942f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.9539f,-1.90156f,0.2576f],left_rotation:[-0.147f,-0.0314f,0.0997f,0.9836f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.15896f,0.5031f],left_rotation:[0.0785f,0f,0f,0.9969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.2812f,-2.42026f,0.0799f],left_rotation:[0.2123f,0f,0f,0.9772f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.2812f,-2.42546f,0.0401f],left_rotation:[0.2544f,0f,0f,0.9671f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
