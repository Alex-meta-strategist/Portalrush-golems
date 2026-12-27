# Murmuroche, animation « walk », pose 6
scoreboard players set @s moteur.pose 102
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.017f,-0.35547f,0.2546f],left_rotation:[0.0855f,0.2979f,0.0481f,0.9496f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1003f,-2.34587f,-0.1467f],left_rotation:[0.1183f,-0.0099f,0.1123f,0.9866f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0195f,-2.67127f,-0.1905f],left_rotation:[0.0518f,0.0287f,-0.3611f,0.9307f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
