# Crocaille, animation « idle », pose 3
scoreboard players set @s moteur.pose 49
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.0509f,-0.48311f,1.1563f],left_rotation:[0.0078f,0.0608f,0.0141f,0.998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
