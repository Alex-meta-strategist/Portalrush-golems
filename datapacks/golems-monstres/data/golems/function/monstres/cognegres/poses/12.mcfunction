# Cognegrès, animation « death », pose 12
scoreboard players set @s moteur.pose 13
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.036f,-1.33177f,0.4812f],left_rotation:[0.2808f,-0.0509f,0.0072f,0.9584f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.956 ~ #minecraft:air run tp @s ~ ~-0.5 ~
