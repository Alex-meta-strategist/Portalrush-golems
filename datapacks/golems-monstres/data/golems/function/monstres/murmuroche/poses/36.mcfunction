# Murmuroche, animation « death », pose 18
scoreboard players set @s moteur.pose 37
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0345f,-2.90683f,-0.489f],left_rotation:[0.6194f,0.027f,-0.0961f,0.7787f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.413 ~ #minecraft:air run tp @s ~ ~-0.5 ~
