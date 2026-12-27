# Murmuroche, animation « idle », pose 4
scoreboard players set @s moteur.pose 44
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.7905f,-1.07306f,-0.0042f],left_rotation:[-0.1388f,0.0202f,-0.1465f,0.9792f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.9755f,-1.77046f,0.6895f],left_rotation:[-0.4547f,0.0657f,-0.1252f,0.8794f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.7789f,-1.10686f,-0.0041f],left_rotation:[-0.1268f,-0.0118f,0.0949f,0.9873f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0143f,-0.34866f,-0.0426f],left_rotation:[-0.0196f,-0.2749f,-0.0112f,0.9612f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.0923f,-2.75266f,0.06f],left_rotation:[-0.0092f,-0.0021f,-0.0587f,0.9982f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
