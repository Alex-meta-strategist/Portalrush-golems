# Rouleroc, animation « idle », pose 2
scoreboard players set @s moteur.pose 32
scoreboard players add @s moteur.suite 10
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.0043f,-0.58168f,0.0309f],left_rotation:[-0.013f,-0.0692f,0.0148f,0.9974f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[0f,-0.56168f,0.0032f],left_rotation:[0.0155f,0.0004f,0.0257f,0.9995f],scale:[1.0108f,1.0108f,1.0108f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.7306f,-0.69148f,0.1079f],left_rotation:[-0.0317f,0.0014f,-0.0419f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.7314f,-0.69528f,0.0948f],left_rotation:[-0.0022f,-0.0001f,0.043f,0.9991f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
