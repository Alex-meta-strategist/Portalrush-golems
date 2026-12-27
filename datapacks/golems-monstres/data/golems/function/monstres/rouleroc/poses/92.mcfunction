# Rouleroc, animation « spawn », pose 12
scoreboard players set @s moteur.pose 93
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.65146f,0.0314f],left_rotation:[-0.1168f,0f,0f,-0.9931f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.56216f,0.0031f],left_rotation:[0f,0f,0f,-1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7594f,-0.84916f,0.0002f],left_rotation:[0.219f,-0.0675f,0.0005f,0.9734f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7594f,-0.84916f,0.0002f],left_rotation:[0.219f,0.0675f,-0.0005f,0.9734f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
