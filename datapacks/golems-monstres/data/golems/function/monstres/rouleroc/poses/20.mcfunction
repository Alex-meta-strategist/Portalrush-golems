# Rouleroc, animation « death », pose 10
scoreboard players set @s moteur.pose 21
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0058f,-0.64539f,-0.598f],left_rotation:[-0.9063f,-0.113f,0.0508f,0.4041f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0006f,-0.66549f,-0.5075f],left_rotation:[-0.8323f,-0.089f,0.0582f,0.544f],scale:[0.99f,0.99f,0.99f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.612 ~ #minecraft:air run tp @s ~ ~-0.5 ~
