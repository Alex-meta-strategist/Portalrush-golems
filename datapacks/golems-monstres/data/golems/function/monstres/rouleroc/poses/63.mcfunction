# Rouleroc, animation « pounce_land », pose 7
scoreboard players set @s moteur.pose 64
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.62576f,0.031f],left_rotation:[0.0908f,0f,0f,-0.9959f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-0.56156f,0.0031f],left_rotation:[0f,0f,0f,-1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7837f,-0.63376f,0.145f],left_rotation:[-0.1073f,0.0074f,-0.1651f,0.9804f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7837f,-0.63376f,0.145f],left_rotation:[-0.1073f,-0.0074f,0.1651f,0.9804f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
