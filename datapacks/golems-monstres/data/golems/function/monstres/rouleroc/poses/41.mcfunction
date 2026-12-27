# Rouleroc, animation « idle », pose 12
scoreboard players set @s moteur.pose 31
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.003f,-0.53938f,0.0311f],left_rotation:[0.0098f,-0.0481f,-0.0206f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0002f,-0.54348f,0.0032f],left_rotation:[0.0111f,-0.0386f,-0.0217f,0.999f],scale:[1.0167f,1.0167f,1.0167f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.7427f,-0.65158f,0.0937f],left_rotation:[0.0001f,-0.0002f,-0.0698f,0.9976f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.7415f,-0.64858f,0.1056f],left_rotation:[-0.0264f,-0.0016f,0.068f,0.9973f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
