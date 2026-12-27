# Rouleroc, animation « spawn », pose 10
scoreboard players set @s moteur.pose 91
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.39658f,0.0298f],left_rotation:[0.1811f,0f,0f,-0.9835f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.49348f,0.0031f],left_rotation:[0.1021f,0f,0f,-0.9948f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.7095f,-0.35988f,0.246f],left_rotation:[-0.4505f,0.1746f,-0.3164f,0.8164f],scale:[0.96f,0.96f,0.96f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.7095f,-0.35988f,0.246f],left_rotation:[-0.4505f,-0.1746f,0.3164f,0.8164f],scale:[0.96f,0.96f,0.96f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.2668f,-1.12488f,0.09f],left_rotation:[0f,0f,0f,1f],scale:[0.96f,0.96f,0.96f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.2668f,-1.12488f,0.09f],left_rotation:[0f,0f,0f,1f],scale:[0.96f,0.96f,0.96f],right_rotation:[0f,0f,0f,1f]}}
