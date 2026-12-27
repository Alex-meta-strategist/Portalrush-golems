# Crocaille, animation « death », pose 6
scoreboard players set @s moteur.pose 19
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1818f,-0.86081f,1.0724f],left_rotation:[0.1422f,-0.1356f,0.0237f,0.9802f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.748 ~ #minecraft:air run tp @s ~ ~-0.5 ~
