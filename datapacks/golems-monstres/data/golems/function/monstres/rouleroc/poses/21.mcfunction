# Rouleroc, animation « death », pose 11
scoreboard players set @s moteur.pose 22
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0061f,-0.64218f,-0.5533f],left_rotation:[-0.8655f,-0.0995f,0.0562f,0.4877f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.2812f,-1.12458f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.2812f,-1.12458f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.612 ~ #minecraft:air run tp @s ~ ~-0.5 ~
