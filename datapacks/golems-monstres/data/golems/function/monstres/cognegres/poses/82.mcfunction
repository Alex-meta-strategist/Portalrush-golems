# Cognegrès, animation « swing », pose 5
scoreboard players set @s moteur.pose 83
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.2398f,-0.97007f,-0.0054f],left_rotation:[0.0903f,0.6052f,-0.0694f,0.7879f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
