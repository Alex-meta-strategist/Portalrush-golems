# Rouleroc, animation « spawn », pose 7
scoreboard players set @s moteur.pose 88
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.33922f,0.0251f],left_rotation:[0.3366f,0f,0f,-0.9417f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
