# Gravéternel, animation « idle », pose 16
scoreboard players set @s moteur.pose 85
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.4643f,-3.10205f,0.2859f],left_rotation:[-0.0983f,-0.0236f,0.0855f,0.9912f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
