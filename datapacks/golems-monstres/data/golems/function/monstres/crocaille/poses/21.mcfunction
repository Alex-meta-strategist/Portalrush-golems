# Crocaille, animation « death », pose 9
scoreboard players set @s moteur.pose 22
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0577f,-0.60618f,0.4727f],left_rotation:[0.0518f,0.0078f,0.1485f,0.9875f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0738f,-0.74898f,-0.5281f],left_rotation:[0f,0f,0.3075f,0.9515f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.748 ~ #minecraft:air run tp @s ~ ~-0.5 ~
