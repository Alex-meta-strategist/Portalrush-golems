# Cognegrès, animation « slam », pose 8
scoreboard players set @s moteur.pose 68
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.90042f,-0.434f],left_rotation:[-0.1613f,0f,0f,0.9869f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-1.204f,-0.26142f,-0.7213f],left_rotation:[-0.8852f,-0.1203f,-0.0193f,-0.4489f],scale:[1.06f,1.06f,1.06f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[1.204f,-0.26142f,-0.7213f],left_rotation:[-0.8852f,0.1203f,0.0193f,-0.4489f],scale:[1.06f,1.06f,1.06f],right_rotation:[0f,0f,0f,1f]}}
