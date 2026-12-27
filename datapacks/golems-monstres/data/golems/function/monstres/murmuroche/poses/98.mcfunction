# Murmuroche, animation « walk », pose 3
scoreboard players set @s moteur.pose 99
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0035f,-0.3854f,0.2497f],left_rotation:[0.0955f,-0.0894f,-0.0145f,0.9913f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
