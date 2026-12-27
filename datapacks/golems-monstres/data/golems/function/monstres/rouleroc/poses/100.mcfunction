# Rouleroc, animation « tape », pose 6
scoreboard players set @s moteur.pose 101
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.79318f,0.4557f],left_rotation:[0.4479f,0f,0f,0.8941f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.66258f,0.2505f],left_rotation:[0.255f,0f,0f,0.9669f],scale:[1.09f,1.09f,1.09f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7133f,-1.02948f,0.7136f],left_rotation:[0.0336f,-0.0356f,0.0404f,0.998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7133f,-1.02948f,0.7136f],left_rotation:[0.0336f,0.0356f,-0.0404f,0.998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
