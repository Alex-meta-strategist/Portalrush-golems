# Rouleroc, animation « death », pose 15
scoreboard players set @s moteur.pose 26
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.0058f,-0.66574f,-0.5262f],left_rotation:[-0.8434f,-0.0886f,0.0554f,0.527f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.612 ~ #minecraft:air run tp @s ~ ~-0.5 ~
