# Cognegrès, animation « idle », pose 5
scoreboard players set @s moteur.pose 30
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.9698f,-1.8889f,0.2707f],left_rotation:[-0.1844f,-0.0193f,0.0993f,0.9776f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
