# Murmuroche, animation « cast », pose 14
scoreboard players set @s moteur.pose 15
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-2.33675f,0.2155f],left_rotation:[0.0249f,0f,0f,0.9997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
