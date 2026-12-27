# Rouleroc, animation « coup_de_boule », pose 6
scoreboard players set @s moteur.pose 7
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.58143f,0.2456f],left_rotation:[0.1953f,0f,0f,0.9808f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.7198f,-0.68493f,0.1315f],left_rotation:[-0.0161f,0.0044f,-0.0157f,0.9997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.7198f,-0.68493f,0.1315f],left_rotation:[-0.0161f,-0.0044f,0.0157f,0.9997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
