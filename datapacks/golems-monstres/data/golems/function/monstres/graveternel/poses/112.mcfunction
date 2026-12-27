# Gravéternel, animation « seisme », pose 4
scoreboard players set @s moteur.pose 113
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1759f,-2.50666f,2.2719f],left_rotation:[-0.4361f,-0.0703f,0.068f,0.8946f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9551f,-2.84896f,1.2785f],left_rotation:[-0.5952f,0.1292f,-0.0847f,0.7886f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
