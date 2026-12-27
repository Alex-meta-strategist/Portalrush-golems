# Rouleroc, animation « idle », pose 1
scoreboard players set @s moteur.pose 31
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0024f,-0.54419f,0.0311f],left_rotation:[0.0111f,-0.0386f,-0.0217f,0.999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0002f,-0.54359f,0.0032f],left_rotation:[0.0111f,-0.0386f,-0.0217f,0.999f],scale:[1.0167f,1.0167f,1.0167f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.7413f,-0.65809f,0.09f],left_rotation:[0.0084f,-0.0006f,-0.0663f,0.9978f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.7404f,-0.65549f,0.1009f],left_rotation:[-0.016f,-0.001f,0.0649f,0.9978f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.2688f,-1.13689f,0.0938f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.2688f,-1.13689f,0.0938f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
