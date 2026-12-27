# Rouleroc, animation « idle », pose 7
scoreboard players set @s moteur.pose 37
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.7316f,-0.69823f,0.0733f],left_rotation:[0.045f,0.002f,0.0424f,0.9981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
