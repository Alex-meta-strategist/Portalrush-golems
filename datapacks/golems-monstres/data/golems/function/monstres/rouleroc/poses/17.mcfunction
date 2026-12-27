# Rouleroc, animation « death », pose 7
scoreboard players set @s moteur.pose 18
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0038f,-0.62792f,-0.1991f],left_rotation:[-0.4051f,-0.0256f,0.0853f,0.9099f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9859f,-0.91652f,-0.1135f],left_rotation:[-0.1305f,0.0898f,-0.5891f,0.7924f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0215f,-0.91882f,-0.2664f],left_rotation:[0.0633f,0.0326f,0.6172f,0.7836f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.281f,-1.12482f,0.0021f],left_rotation:[0f,0f,0f,1f],scale:[0.0225f,0.0225f,0.0225f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.281f,-1.12482f,0.0021f],left_rotation:[0f,0f,0f,1f],scale:[0.0225f,0.0225f,0.0225f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.612 ~ #minecraft:air run tp @s ~ ~-0.5 ~
