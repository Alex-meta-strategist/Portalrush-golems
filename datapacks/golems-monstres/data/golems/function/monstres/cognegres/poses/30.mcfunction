# Cognegrès, animation « idle », pose 6
scoreboard players set @s moteur.pose 31
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-0.8745f,-1.86599f,0.4168f],left_rotation:[-0.2576f,0.0435f,-0.0722f,0.9626f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
