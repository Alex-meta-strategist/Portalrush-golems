# Rouleroc, animation « coup_de_boule », pose 5
scoreboard players set @s moteur.pose 6
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.69754f,0.397f],left_rotation:[0.391f,0f,0f,0.9204f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-0.56264f,0.0865f],left_rotation:[0.07f,0f,0f,0.9975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7762f,-0.79804f,0.4034f],left_rotation:[0.1252f,-0.0242f,-0.1353f,0.9826f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7762f,-0.79804f,0.4034f],left_rotation:[0.1252f,0.0242f,0.1353f,0.9826f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function golems:monstres/rouleroc/coup/coup_de_boule_10
