# Gravéternel, animation « idle », pose 10
scoreboard players set @s moteur.pose 79
scoreboard players add @s moteur.suite 12
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-1.2533f,-2.68251f,2.0483f],left_rotation:[-0.2826f,0.0401f,-0.0596f,0.9565f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
