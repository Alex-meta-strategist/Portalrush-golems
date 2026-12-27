# Gravéternel, animation « idle », pose 14
scoreboard players set @s moteur.pose 83
scoreboard players add @s moteur.suite 8
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-1.3648f,-3.02757f,1.8945f],left_rotation:[-0.1978f,0.0239f,-0.066f,0.9777f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
