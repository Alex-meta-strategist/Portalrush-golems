# Rouleroc, animation « death », pose 8
scoreboard players set @s moteur.pose 19
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0085f,-0.65101f,-0.4678f],left_rotation:[-0.8083f,-0.093f,0.0642f,0.5778f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0006f,-0.66561f,-0.5057f],left_rotation:[-0.8392f,-0.0975f,0.0617f,0.5314f],scale:[0.97f,0.97f,0.97f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0092f,-1.06031f,-0.3597f],left_rotation:[-0.1348f,0.1333f,-0.7066f,0.6818f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0504f,-1.04221f,-0.5796f],left_rotation:[0.1004f,0.0975f,0.7403f,0.6575f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.612 ~ #minecraft:air run tp @s ~ ~-0.5 ~
