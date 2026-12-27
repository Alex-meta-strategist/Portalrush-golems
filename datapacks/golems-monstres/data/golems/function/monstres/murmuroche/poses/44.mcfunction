# Murmuroche, animation « idle », pose 5
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.0112f,-1.33555f,-0.0012f],left_rotation:[-0.0015f,0f,-0.0099f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.0054f,-0.29045f,0.0534f],left_rotation:[-0.0115f,-0.0366f,-0.0102f,0.9992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.0284f,-2.04775f,0.0042f],left_rotation:[-0.0119f,0.0001f,-0.0198f,0.9997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.049f,-2.41515f,0.0243f],left_rotation:[-0.0571f,0.0007f,-0.0441f,0.9974f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
