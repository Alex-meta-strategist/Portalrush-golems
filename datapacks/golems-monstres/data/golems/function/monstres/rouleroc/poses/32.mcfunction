# Rouleroc, animation « idle », pose 3
scoreboard players set @s moteur.pose 33
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.7362f,-0.68297f,0.0721f],left_rotation:[0.0476f,-0.0025f,-0.0531f,0.9975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.7355f,-0.68117f,0.0818f],left_rotation:[0.0264f,0.0014f,0.052f,0.9983f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
