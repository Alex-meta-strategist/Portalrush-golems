# Cognegrès, animation « idle », pose 9
scoreboard players set @s moteur.pose 34
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.9194f,-1.92536f,0.3056f],left_rotation:[-0.172f,0.0292f,-0.0824f,0.9812f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
