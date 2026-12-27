# Crocaille, animation « death », pose 15
scoreboard players set @s moteur.pose 28
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.1995f,-1.00992f,1.3391f],left_rotation:[0.16f,0.1581f,0.6848f,0.6931f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.0366f,-0.57242f,0.4043f],left_rotation:[0.0372f,0.0368f,0.7019f,0.7104f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.0312f,-1.00992f,-0.0625f],left_rotation:[0f,0f,0.7028f,0.7114f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.748 ~ #minecraft:air run tp @s ~ ~-0.5 ~
