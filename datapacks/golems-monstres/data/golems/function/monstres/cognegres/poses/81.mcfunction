# Cognegrès, animation « swing », pose 4
scoreboard players set @s moteur.pose 82
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.1048f,-1.07348f,0.7904f],left_rotation:[-0.1402f,0.5485f,0.2254f,0.7929f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.7771f,-1.54408f,0.8597f],left_rotation:[-0.4758f,0.3941f,0.4313f,0.6575f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.5158f,-0.91108f,-0.8018f],left_rotation:[-0.0426f,0.3622f,0.7539f,0.5464f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.3854f,-0.72938f,-1.0164f],left_rotation:[-0.2029f,0.1575f,0.8143f,0.5205f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
