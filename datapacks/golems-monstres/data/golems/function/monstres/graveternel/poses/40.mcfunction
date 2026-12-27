# Gravéternel, animation « death », pose 20
scoreboard players set @s moteur.pose 41
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3461f,-3.85129f,2.526f],left_rotation:[0.5908f,-0.2664f,-0.2789f,0.7087f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.5213f,-3.80009f,0.0404f],left_rotation:[0.5188f,-0.0108f,-0.0501f,0.8533f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.658 ~ #minecraft:air run tp @s ~ ~-0.5 ~
