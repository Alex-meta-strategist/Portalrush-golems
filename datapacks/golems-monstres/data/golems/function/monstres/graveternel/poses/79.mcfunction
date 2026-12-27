# Gravéternel, animation « idle », pose 11
scoreboard players set @s moteur.pose 80
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-1.3299f,-2.8714f,0.8033f],left_rotation:[-0.4232f,0.0377f,-0.0494f,0.9039f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.2592f,-2.7419f,2.006f],left_rotation:[-0.2696f,0.0338f,-0.0537f,0.9609f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[1.4547f,-3.1011f,0.2739f],left_rotation:[-0.1016f,-0.0197f,0.0816f,0.9913f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
