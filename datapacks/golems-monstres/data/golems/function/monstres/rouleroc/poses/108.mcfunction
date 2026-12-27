# Rouleroc, animation « walk », pose 4
scoreboard players set @s moteur.pose 109
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0051f,-0.681f,0.0352f],left_rotation:[-0.12f,-0.0036f,0.0063f,-0.9927f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0054f,-0.6749f,0.0036f],left_rotation:[-0.12f,-0.0036f,0.0063f,-0.9927f],scale:[1.02f,1.02f,1.02f],right_rotation:[0f,0f,0f,1f]}}
