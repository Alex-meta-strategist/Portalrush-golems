# Cognegrès, animation « walk », pose 3
scoreboard players set @s moteur.pose 97
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.8744f,-1.90802f,0.4868f],left_rotation:[-0.2623f,0.0519f,-0.0731f,0.9608f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.9853f,-1.94732f,0.1988f],left_rotation:[-0.0657f,-0.0319f,0.0985f,0.9925f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.2802f,-2.28202f,0.0948f],left_rotation:[0.5888f,-0.0268f,-0.0295f,0.8073f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.2819f,-2.38942f,0.1563f],left_rotation:[0.0011f,-0.0004f,-0.0021f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
