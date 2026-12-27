# Rouleroc, animation « death », pose 9
scoreboard players set @s moteur.pose 20
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0066f,-0.6423f,-0.5951f],left_rotation:[-0.8992f,-0.1096f,0.0544f,0.4202f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.986f,-0.9834f,-0.4892f],left_rotation:[-0.1311f,0.1139f,-0.6461f,0.7432f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.022f,-0.9723f,-0.673f],left_rotation:[0.0764f,0.0713f,0.6783f,0.7273f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.612 ~ #minecraft:air run tp @s ~ ~-0.5 ~
