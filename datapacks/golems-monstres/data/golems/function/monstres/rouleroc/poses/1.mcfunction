# Rouleroc, animation « coup_de_boule », pose 1
scoreboard players set @s moteur.pose 2
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.57838f,-0.1805f],left_rotation:[-0.3432f,0f,0f,0.9392f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.59638f,-0.2019f],left_rotation:[-0.3432f,0f,0f,0.9392f],scale:[1.045f,1.045f,1.045f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.7661f,-0.68328f,-0.2571f],left_rotation:[0.3111f,-0.0421f,-0.1273f,0.9409f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.7661f,-0.68328f,-0.2571f],left_rotation:[0.3111f,0.0421f,0.1273f,0.9409f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.2688f,-1.13718f,0.0938f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.2688f,-1.13718f,0.0938f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
