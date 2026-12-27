# Rouleroc, animation « idle », pose 6
scoreboard players set @s moteur.pose 36
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.0043f,-0.58164f,0.0309f],left_rotation:[-0.013f,0.0685f,-0.0152f,0.9974f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
