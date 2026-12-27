# Gravéternel, animation « idle », pose 12
scoreboard players set @s moteur.pose 81
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-0.0552f,-1.03069f,0.7725f],left_rotation:[0.0266f,-0.0538f,-0.0069f,0.9982f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
