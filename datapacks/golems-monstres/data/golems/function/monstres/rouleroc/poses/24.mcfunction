# Rouleroc, animation « death », pose 14
scoreboard players set @s moteur.pose 25
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0005f,-0.69105f,-0.5136f],left_rotation:[-0.8434f,-0.0886f,0.0554f,0.527f],scale:[0.8f,0.8f,0.8f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.612 ~ #minecraft:air run tp @s ~ ~-0.5 ~
