# Gravéternel, animation « seisme », pose 12
scoreboard players set @s moteur.pose 121
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.4495f,-0.44098f,-2.288f],left_rotation:[-0.8663f,-0.0857f,-0.015f,-0.4918f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
