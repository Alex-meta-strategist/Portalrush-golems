# Gravéternel, animation « piliers », pose 5
scoreboard players set @s moteur.pose 91
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6892f,-2.09338f,1.69f],left_rotation:[-0.8273f,-0.0832f,0.1547f,0.5336f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8974f,-1.11128f,2.2546f],left_rotation:[-0.6982f,-0.0492f,0.1686f,0.694f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.4705f,-2.10298f,1.0482f],left_rotation:[-0.8492f,0.1914f,0.0749f,0.4864f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
