# Murmuroche, animation « death », pose 16
scoreboard players set @s moteur.pose 35
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0688f,-2.94705f,-0.6689f],left_rotation:[0.7073f,-0.1547f,0.113f,0.6804f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.413 ~ #minecraft:air run tp @s ~ ~-0.5 ~
