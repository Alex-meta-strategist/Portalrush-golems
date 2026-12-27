# Gravéternel, animation « piliers », pose 20
scoreboard players set @s moteur.pose 106
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.5313f,-3.06483f,0.5001f],left_rotation:[-0.2865f,0f,-0.0985f,0.953f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.7053f,-3.59413f,1.5891f],left_rotation:[0.0094f,-0.0311f,-0.0881f,0.9956f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.3282f,-1.52813f,0.1772f],left_rotation:[0.0316f,-0.0178f,0.098f,0.9945f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.294f,-3.09553f,1.0418f],left_rotation:[-0.2449f,-0.0803f,0.0445f,0.9652f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
