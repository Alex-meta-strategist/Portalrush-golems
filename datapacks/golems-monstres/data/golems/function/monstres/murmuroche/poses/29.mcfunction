# Murmuroche, animation « death », pose 11
scoreboard players set @s moteur.pose 30
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0102f,-2.5508f,0.5625f],left_rotation:[0.5865f,-0.0237f,-0.0329f,0.8089f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0417f,-2.1768f,1.5458f],left_rotation:[0.4978f,-0.0199f,-0.0353f,0.8664f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.5318f,-3.0158f,0.7364f],left_rotation:[0.1812f,0.4935f,-0.3149f,0.7903f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7665f,-2.5272f,0.8186f],left_rotation:[0.387f,-0.4257f,0.4516f,0.6819f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.4887f,-3.2296f,0.8383f],left_rotation:[0.1305f,-0.5545f,0.2788f,0.7731f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.1217f,-2.9115f,-0.8405f],left_rotation:[0.5499f,0.0596f,-0.1939f,0.8102f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.413 ~ #minecraft:air run tp @s ~ ~-0.5 ~
