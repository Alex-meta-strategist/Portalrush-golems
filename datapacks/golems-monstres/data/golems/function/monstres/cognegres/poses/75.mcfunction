# Cognegrès, animation « slam », pose 16
scoreboard players set @s moteur.pose 76
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9058f,-1.90304f,0.2587f],left_rotation:[-0.1695f,0.0458f,-0.078f,0.9814f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9509f,-1.93624f,0.1247f],left_rotation:[-0.082f,-0.0468f,0.0971f,0.9908f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.2812f,-2.56154f,0.0875f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
