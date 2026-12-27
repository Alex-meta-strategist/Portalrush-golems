# Crocaille, animation « walk », pose 8
scoreboard players set @s moteur.pose 98
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0504f,-0.54451f,1.1578f],left_rotation:[0.027f,0.0002f,0.0003f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.3266f,-0.97561f,0.3046f],left_rotation:[0.1443f,-0.0359f,0.0404f,0.9881f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.3115f,-1.26321f,0.3542f],left_rotation:[-0.3322f,-0.0506f,0.019f,0.9417f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.3099f,-1.07861f,-0.3619f],left_rotation:[0.4322f,0.0158f,0.0064f,0.9016f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
