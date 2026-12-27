# Rouleroc, animation « pounce_prepare », pose 4
scoreboard players set @s moteur.pose 72
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.70978f,-0.1209f],left_rotation:[0.8868f,0f,0f,0.4621f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
