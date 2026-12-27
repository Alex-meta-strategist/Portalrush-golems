# Rouleroc, animation « idle », pose 4
scoreboard players set @s moteur.pose 34
scoreboard players add @s moteur.suite 8
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.004f,-0.53826f,0.0311f],left_rotation:[0.0055f,0.0643f,0.0186f,0.9977f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
