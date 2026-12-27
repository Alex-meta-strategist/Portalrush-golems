# Cognegrès, animation « idle », pose 8
scoreboard players set @s moteur.pose 33
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.9559f,-1.93327f,0.2119f],left_rotation:[-0.1051f,-0.0298f,0.1004f,0.9889f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
