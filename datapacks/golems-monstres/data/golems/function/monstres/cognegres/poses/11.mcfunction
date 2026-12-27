# Cognegrès, animation « death », pose 11
scoreboard players set @s moteur.pose 12
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0439f,-1.45028f,0.8407f],left_rotation:[0.4314f,-0.001f,0.0223f,0.9019f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.804f,-1.42228f,0.5887f],left_rotation:[0.1275f,-0.1374f,0.19f,0.9637f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.0865f,-2.25288f,0.3668f],left_rotation:[0.0107f,-0.1447f,0.1713f,0.9745f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0011f,-2.04608f,0.1384f],left_rotation:[0.352f,-0.0516f,-0.0051f,0.9346f],scale:[0.3275f,0.3275f,0.3275f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0584f,-1.84398f,0.8513f],left_rotation:[0.352f,-0.0516f,-0.0051f,0.9346f],scale:[0.3275f,0.3275f,0.3275f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.0301f,-1.02678f,0.3148f],left_rotation:[0.426f,-0.0397f,-0.0428f,0.9028f],scale:[0.3275f,0.3275f,0.3275f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.956 ~ #minecraft:air run tp @s ~ ~-0.5 ~
