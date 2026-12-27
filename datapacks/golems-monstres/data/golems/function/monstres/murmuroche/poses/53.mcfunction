# Murmuroche, animation « idle », pose 14
scoreboard players set @s moteur.pose 54
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.8505f,-1.50196f,0.8078f],left_rotation:[-0.5486f,0.0419f,-0.0671f,0.8323f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
