# Rouleroc, animation « coup_de_boule », pose 3
scoreboard players set @s moteur.pose 4
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.59206f,-0.2205f],left_rotation:[-0.3973f,0f,0f,0.9177f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.60916f,-0.232f],left_rotation:[-0.3866f,0f,0f,0.9222f],scale:[1.084f,1.084f,1.084f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.7724f,-0.67906f,-0.3202f],left_rotation:[0.3654f,-0.0595f,-0.1502f,0.9167f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.7724f,-0.67906f,-0.3202f],left_rotation:[0.3654f,0.0595f,0.1502f,0.9167f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
