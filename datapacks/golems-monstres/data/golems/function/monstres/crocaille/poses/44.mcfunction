# Crocaille, animation « gore », pose 12
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4281f,-0.62725f,0.4062f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4281f,-0.62725f,0.375f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,-0.74785f,-1.1983f],left_rotation:[-0.2988f,0f,0f,0.9543f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3125f,-0.85775f,-0.4692f],left_rotation:[-0.1241f,0f,0f,0.9923f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3125f,-0.85775f,-0.4692f],left_rotation:[-0.1241f,0f,0f,0.9923f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,-0.65845f,-0.0625f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
