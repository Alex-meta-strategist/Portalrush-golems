# Murmuroche, animation « cast », pose 5
scoreboard players set @s moteur.pose 6
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.008f,-1.26744f,-0.058f],left_rotation:[0.0283f,0.159f,-0.0051f,0.9869f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0357f,-0.22994f,0.0876f],left_rotation:[0.0454f,0.0368f,-0.0097f,0.9982f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.737f,-1.04144f,0.1967f],left_rotation:[-0.424f,0.0824f,0.1716f,0.8854f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7587f,-1.03984f,-0.2989f],left_rotation:[-0.5417f,0.1855f,0.0155f,0.8197f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.037f,-0.55894f,0.2934f],left_rotation:[-0.9586f,0.1226f,0.1395f,0.2158f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0271f,-0.31734f,-0.0066f],left_rotation:[0.019f,-0.4256f,-0.0225f,0.9044f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
