# Cognegrès, animation « walk », pose 7
scoreboard players set @s moteur.pose 101
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.2963f,-2.13228f,0.099f],left_rotation:[-0.2969f,0.009f,0.0249f,0.9545f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
