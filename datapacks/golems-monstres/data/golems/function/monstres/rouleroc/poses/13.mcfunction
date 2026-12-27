# Rouleroc, animation « death », pose 3
scoreboard players set @s moteur.pose 14
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0053f,-0.58186f,-0.0036f],left_rotation:[0.1493f,0.081f,0.0929f,0.9811f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.0004f,-0.56466f,-0.0636f],left_rotation:[0.0746f,0.0568f,0.0657f,0.9934f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.8267f,-0.64486f,0.0693f],left_rotation:[0.0147f,-0.0158f,-0.2444f,0.9694f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.8267f,-0.64486f,0.0693f],left_rotation:[0.0147f,0.0158f,0.2444f,0.9694f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.2695f,-1.13636f,0.0881f],left_rotation:[0f,0f,0f,1f],scale:[0.94f,0.94f,0.94f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.2695f,-1.13636f,0.0881f],left_rotation:[0f,0f,0f,1f],scale:[0.94f,0.94f,0.94f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.612 ~ #minecraft:air run tp @s ~ ~-0.5 ~
