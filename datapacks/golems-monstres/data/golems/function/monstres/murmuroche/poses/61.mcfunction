# Murmuroche, animation « idle », pose 22
scoreboard players set @s moteur.pose 62
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0285f,-2.61648f,-0.0097f],left_rotation:[-0.0718f,-0.0025f,0.0472f,0.9963f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
