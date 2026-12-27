# Cognegrès, animation « walk », pose 10
scoreboard players set @s moteur.pose 104
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.9338f,-1.92275f,0.4298f],left_rotation:[-0.1962f,0.0478f,-0.0765f,0.9764f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.933f,-1.92065f,0.2598f],left_rotation:[-0.1322f,-0.0374f,0.0969f,0.9858f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.2809f,-2.29355f,0.0811f],left_rotation:[0.5919f,0.0241f,0.0309f,0.8051f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
