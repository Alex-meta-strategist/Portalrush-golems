# Gravéternel, animation « idle », pose 4
scoreboard players set @s moteur.pose 73
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[1.4633f,-3.10057f,0.2794f],left_rotation:[-0.1016f,-0.0211f,0.0845f,0.991f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
