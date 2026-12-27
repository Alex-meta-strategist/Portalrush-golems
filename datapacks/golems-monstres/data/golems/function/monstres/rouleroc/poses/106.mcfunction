# Rouleroc, animation « walk », pose 2
scoreboard players set @s moteur.pose 107
scoreboard players add @s moteur.suite 8
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0027f,-0.66752f,-0.0371f],left_rotation:[0.9948f,0.0021f,0.003f,-0.1013f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0025f,-0.67062f,-0.0038f],left_rotation:[0.9948f,0.0021f,0.003f,-0.1013f],scale:[1.02f,1.02f,1.02f],right_rotation:[0f,0f,0f,1f]}}
