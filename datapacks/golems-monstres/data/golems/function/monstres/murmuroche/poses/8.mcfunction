# Murmuroche, animation « cast », pose 8
scoreboard players set @s moteur.pose 9
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1517f,-0.22041f,-0.5019f],left_rotation:[-0.2193f,0.0306f,0.0508f,0.9739f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0234f,-0.29151f,-0.017f],left_rotation:[-0.1572f,0.0168f,0.0118f,0.9873f],scale:[1.015f,1.015f,1.015f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4608f,-0.42141f,0.6777f],left_rotation:[-0.9444f,0.1156f,0.1419f,0.2733f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6634f,-0.99291f,-0.5597f],left_rotation:[-0.9207f,-0.0325f,0.239f,0.3069f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4311f,-0.08271f,-0.5567f],left_rotation:[-0.9551f,-0.1431f,0.1941f,-0.1719f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1399f,-0.30531f,-0.4467f],left_rotation:[-0.0621f,-0.6645f,0.1265f,0.7339f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
