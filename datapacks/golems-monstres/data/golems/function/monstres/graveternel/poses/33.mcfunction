# Gravéternel, animation « death », pose 13
scoreboard players set @s moteur.pose 34
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0679f,-2.24056f,1.3832f],left_rotation:[0.415f,0.004f,0.0224f,0.9095f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.6515f,-3.64446f,0.7247f],left_rotation:[-0.2675f,0.0677f,-0.1279f,0.9526f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.7107f,-4.07546f,1.7827f],left_rotation:[-0.0447f,0.037f,-0.1399f,0.9885f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-1.9603f,-3.38996f,1.0394f],left_rotation:[-0.3138f,0.0941f,-0.123f,0.9368f],scale:[0.27f,0.27f,0.27f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.6794f,-3.72216f,0.6239f],left_rotation:[-0.0059f,-0.1436f,0.155f,0.9774f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.658 ~ #minecraft:air run tp @s ~ ~-0.5 ~
