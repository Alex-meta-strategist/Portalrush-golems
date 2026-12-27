# Murmuroche, animation « idle », pose 13
scoreboard players set @s moteur.pose 53
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.9648f,-1.41077f,0.8058f],left_rotation:[-0.5366f,-0.0863f,0.1361f,0.8283f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
