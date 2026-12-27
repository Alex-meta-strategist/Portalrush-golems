# Rouleroc, animation « death », pose 13
scoreboard players set @s moteur.pose 24
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.006f,-0.64376f,-0.5028f],left_rotation:[-0.8141f,-0.0831f,0.0587f,0.5717f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.612 ~ #minecraft:air run tp @s ~ ~-0.5 ~
