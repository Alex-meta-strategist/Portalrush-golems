# Rouleroc, animation « death », pose 5
scoreboard players set @s moteur.pose 16
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0039f,-0.57014f,-0.0368f],left_rotation:[0.0732f,0.0576f,0.067f,0.9934f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.8579f,-0.67294f,0.0255f],left_rotation:[-0.0959f,0.0353f,-0.3443f,0.9333f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.8661f,-0.67834f,-0.011f],left_rotation:[-0.0425f,-0.0171f,0.3523f,0.9348f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.612 ~ #minecraft:air run tp @s ~ ~-0.5 ~
