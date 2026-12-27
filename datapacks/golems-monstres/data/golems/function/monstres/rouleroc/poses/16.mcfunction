# Rouleroc, animation « death », pose 6
scoreboard players set @s moteur.pose 17
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.002f,-0.58343f,-0.075f],left_rotation:[-0.0596f,0.0359f,0.0764f,0.9946f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0002f,-0.62663f,-0.177f],left_rotation:[-0.2826f,-0.0032f,0.0828f,0.9557f],scale:[1.02f,1.02f,1.02f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.612 ~ #minecraft:air run tp @s ~ ~-0.5 ~
