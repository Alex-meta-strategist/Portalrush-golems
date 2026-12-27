# Gravéternel, animation « death », pose 11
scoreboard players set @s moteur.pose 32
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0012f,-3.30288f,0.137f],left_rotation:[0.3127f,-0.0515f,0.0004f,0.9485f],scale:[0.27f,0.27f,0.27f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0051f,-4.05458f,0.4608f],left_rotation:[0.094f,-0.0006f,-0.0063f,0.9955f],scale:[0.27f,0.27f,0.27f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.658 ~ #minecraft:air run tp @s ~ ~-0.5 ~
