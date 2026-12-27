# Murmuroche, animation « death », pose 15
scoreboard players set @s moteur.pose 34
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0048f,-2.74506f,0.5774f],left_rotation:[0.6554f,-0.0286f,-0.0329f,0.754f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.7435f,-2.64036f,0.8435f],left_rotation:[0.4544f,0.4348f,-0.4237f,0.6519f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.7559f,-2.77146f,0.8438f],left_rotation:[0.3957f,-0.5029f,0.3933f,0.6602f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.413 ~ #minecraft:air run tp @s ~ ~-0.5 ~
