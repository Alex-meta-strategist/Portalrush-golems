# Gravéternel, animation « piliers », pose 4
scoreboard players set @s moteur.pose 90
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8313f,-1.35869f,2.3486f],left_rotation:[-0.6298f,-0.0107f,0.1354f,0.7648f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.3435f,-2.34849f,1.1143f],left_rotation:[-0.755f,0.1428f,0.0315f,0.6392f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function golems:monstres/graveternel/coup/piliers_6
