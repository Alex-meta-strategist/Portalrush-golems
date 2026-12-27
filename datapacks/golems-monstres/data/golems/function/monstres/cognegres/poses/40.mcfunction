# Cognegrès, animation « punch », pose 5
scoreboard players set @s moteur.pose 41
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6062f,-0.83369f,-0.6787f],left_rotation:[-0.9523f,-0.0842f,-0.2906f,0.0394f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4518f,-0.08779f,-0.9648f],left_rotation:[-0.8396f,0.0754f,-0.293f,-0.4512f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2222f,-1.06479f,1.0834f],left_rotation:[-0.7569f,-0.3174f,-0.089f,0.5643f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2493f,-2.04459f,0.1078f],left_rotation:[-0.5157f,-0.1326f,-0.009f,0.8464f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2778f,-2.40899f,0.2444f],left_rotation:[-0.1071f,0.001f,-0.0035f,0.9942f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
