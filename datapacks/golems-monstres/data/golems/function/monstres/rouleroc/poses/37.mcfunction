# Rouleroc, animation « idle », pose 8
scoreboard players set @s moteur.pose 38
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.7359f,-0.68482f,0.0718f],left_rotation:[0.0482f,-0.0025f,-0.0523f,0.9975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
