# Murmuroche, animation « cast », pose 17
scoreboard players set @s moteur.pose 18
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.9278f,-1.62302f,0.7482f],left_rotation:[-0.4963f,0.0609f,-0.1055f,0.8596f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.785f,-0.97252f,-0.0021f],left_rotation:[-0.1724f,-0.0212f,0.12f,0.9775f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.9278f,-1.62302f,0.7482f],left_rotation:[-0.4963f,-0.0609f,0.1055f,0.8596f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.26862f,0f],left_rotation:[0f,-1f,0f,0f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
