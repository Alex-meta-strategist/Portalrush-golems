# Rouleroc, animation « coup_de_boule », pose 4
scoreboard players set @s moteur.pose 5
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.47825f,0.8299f],left_rotation:[0.773f,0f,0f,0.6344f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.49025f,0.4703f],left_rotation:[0.5299f,0f,0f,0.848f],scale:[1.1f,1.1f,1.1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7224f,-0.45685f,0.6498f],left_rotation:[0.5847f,-0.0388f,-0.0387f,0.8094f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7224f,-0.45685f,0.6498f],left_rotation:[0.5847f,0.0388f,0.0387f,0.8094f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function golems:monstres/rouleroc/coup/coup_de_boule_8
