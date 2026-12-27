# Rouleroc, animation « run », pose 4
scoreboard players set @s moteur.pose 79
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0029f,-0.67751f,0.0041f],left_rotation:[-0.1382f,-0.0032f,0.0013f,-0.9904f],scale:[1.02f,1.02f,1.02f],right_rotation:[0f,0f,0f,1f]}}
