# Gravéternel, animation « death », pose 19
scoreboard players set @s moteur.pose 40
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0019f,-3.5016f,2.148f],left_rotation:[0.6865f,-0.0599f,-0.0496f,0.7229f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3405f,-3.8114f,2.5335f],left_rotation:[0.584f,-0.2665f,-0.2768f,0.7151f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0942f,-3.145f,5.5712f],left_rotation:[-0.1269f,0.2074f,-0.0762f,0.967f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.7664f,-3.306f,5.2025f],left_rotation:[-0.1269f,0.2074f,-0.0762f,0.967f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0515f,-4.2896f,0.1619f],left_rotation:[0.5817f,-0.0254f,-0.0355f,0.8122f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.658 ~ #minecraft:air run tp @s ~ ~-0.5 ~
