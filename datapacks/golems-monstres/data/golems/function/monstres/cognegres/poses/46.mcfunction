# Cognegrès, animation « punch », pose 11
scoreboard players set @s moteur.pose 47
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5524f,-1.99943f,1.0218f],left_rotation:[-0.2752f,0.1715f,0.0172f,0.9458f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9905f,-1.97433f,-0.1972f],left_rotation:[0.0989f,0.1138f,0.1177f,0.9815f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
