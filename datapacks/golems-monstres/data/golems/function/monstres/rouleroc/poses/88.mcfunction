# Rouleroc, animation « spawn », pose 8
scoreboard players set @s moteur.pose 89
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.81741f,0.0367f],left_rotation:[-0.184f,0f,0f,-0.9829f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.63191f,0.0032f],left_rotation:[0.0083f,0f,0f,-1f],scale:[1.04f,1.04f,1.04f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.4179f,-0.58551f,0.0685f],left_rotation:[-0.1542f,0.0177f,-0.1127f,0.9814f],scale:[0.29f,0.29f,0.29f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.4179f,-0.58551f,0.0685f],left_rotation:[-0.1542f,-0.0177f,0.1127f,0.9814f],scale:[0.29f,0.29f,0.29f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.2333f,-0.90531f,0.0272f],left_rotation:[0f,0f,0f,1f],scale:[0.29f,0.29f,0.29f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.2333f,-0.90531f,0.0272f],left_rotation:[0f,0f,0f,1f],scale:[0.29f,0.29f,0.29f],right_rotation:[0f,0f,0f,1f]}}
