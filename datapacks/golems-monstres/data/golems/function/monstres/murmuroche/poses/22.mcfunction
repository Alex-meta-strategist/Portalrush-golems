# Murmuroche, animation « death », pose 4
scoreboard players set @s moteur.pose 23
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0345f,-1.07857f,-0.2117f],left_rotation:[-0.1184f,0.0054f,-0.0448f,0.9919f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1362f,-0.08517f,-0.5234f],left_rotation:[-0.241f,-0.075f,-0.0439f,0.9666f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7149f,-0.75867f,-0.2774f],left_rotation:[-0.4842f,0.1331f,-0.3775f,0.778f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8332f,-0.67737f,0.7155f],left_rotation:[-0.7211f,0.2542f,-0.3092f,0.5655f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.829f,-0.89837f,-0.2775f],left_rotation:[-0.4956f,-0.0897f,0.3063f,0.8078f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9582f,-0.83647f,0.7156f],left_rotation:[-0.742f,-0.189f,0.2572f,0.5896f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.1129f,-0.16617f,-0.4431f],left_rotation:[-0.1227f,0.0054f,-0.0435f,0.9915f],scale:[0.5789f,0.5789f,0.5789f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.413 ~ #minecraft:air run tp @s ~ ~-0.5 ~
